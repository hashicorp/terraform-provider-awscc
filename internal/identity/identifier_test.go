// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package identity

import (
	"context"
	"testing"

	"github.com/hashicorp/terraform-plugin-framework/path"
	"github.com/hashicorp/terraform-plugin-framework/resource/identityschema"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/tfsdk"
	"github.com/hashicorp/terraform-plugin-framework/types"
	"github.com/hashicorp/terraform-plugin-go/tftypes"
)

func TestSetIdentity(t *testing.T) {
	t.Parallel()

	tests := []struct {
		name       string
		identifier string
		parent     string
		child      string
	}{
		{name: "top-level", identifier: "bucket_name", child: "bucket_name"},
		{name: "nested", identifier: "storage_lens_configuration_id", parent: "storage_lens_configuration", child: "id"},
		{name: "nested with repeated word", identifier: "schedule_schedule_id", parent: "schedule", child: "schedule_id"},
	}

	for _, test := range tests {
		t.Run(test.name, func(t *testing.T) {
			t.Parallel()
			ctx := context.Background()

			attributes := map[string]schema.Attribute{
				test.child: schema.StringAttribute{Required: true},
			}
			valuePath := path.Root(test.child)
			if test.parent != "" {
				attributes = map[string]schema.Attribute{
					test.parent: schema.SingleNestedAttribute{Required: true, Attributes: attributes},
				}
				valuePath = path.Root(test.parent).AtName(test.child)
			}

			s := schema.Schema{Attributes: attributes}
			state := tfsdk.State{Schema: s, Raw: tftypes.NewValue(s.Type().TerraformType(ctx), nil)}
			if diags := state.SetAttribute(ctx, valuePath, "example"); diags.HasError() {
				t.Fatal(diags)
			}

			is := identityschema.Schema{Attributes: map[string]identityschema.Attribute{
				test.identifier: identityschema.StringAttribute{RequiredForImport: true},
			}}
			identity := tfsdk.ResourceIdentity{Schema: is, Raw: tftypes.NewValue(is.Type().TerraformType(ctx), nil)}

			ids := Identifiers{{Name: test.identifier, RequiredForImport: true}}
			if diags := ids.SetIdentity(ctx, nil, &state, &identity); diags.HasError() {
				t.Fatal(diags)
			}

			var got types.String
			if diags := identity.GetAttribute(ctx, path.Root(test.identifier), &got); diags.HasError() {
				t.Fatal(diags)
			}
			if got.ValueString() != "example" {
				t.Errorf("identity %s = %q, want %q", test.identifier, got.ValueString(), "example")
			}
		})
	}
}
