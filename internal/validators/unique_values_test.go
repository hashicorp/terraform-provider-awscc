// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package validators_test

import (
	"context"
	"testing"

	"github.com/google/go-cmp/cmp"
	"github.com/hashicorp/terraform-plugin-framework/attr"
	"github.com/hashicorp/terraform-plugin-framework/diag"
	"github.com/hashicorp/terraform-plugin-framework/path"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
	"github.com/hashicorp/terraform-plugin-framework/types"
	fwvalidators "github.com/hashicorp/terraform-provider-awscc/internal/validators"
)

func TestUniqueValues(t *testing.T) {
	t.Parallel()

	targetGroupType := map[string]attr.Type{
		"target_group_arn": types.StringType,
		"weight":           types.Int64Type,
	}
	targetGroup := func(arn types.String, weight int64) attr.Value {
		return types.ObjectValueMust(targetGroupType, map[string]attr.Value{
			"target_group_arn": arn,
			"weight":           types.Int64Value(weight),
		})
	}
	targetGroups := func(elements ...attr.Value) types.List {
		return types.ListValueMust(types.ObjectType{AttrTypes: targetGroupType}, elements)
	}
	duplicate := func(value string) diag.Diagnostics {
		return diag.Diagnostics{
			diag.NewAttributeErrorDiagnostic(
				path.Root("test"),
				"Duplicate List Value",
				"This attribute contains duplicate values of: "+value,
			),
		}
	}

	type testCase struct {
		val                 types.List
		expectedDiagnostics diag.Diagnostics
	}
	tests := map[string]testCase{
		"null": {
			val: types.ListNull(types.StringType),
		},
		"unknown": {
			val: types.ListUnknown(types.StringType),
		},
		"known values valid": {
			val: types.ListValueMust(types.StringType, []attr.Value{types.StringValue("a"), types.StringValue("b")}),
		},
		"known values duplicate": {
			val:                 types.ListValueMust(types.StringType, []attr.Value{types.StringValue("a"), types.StringValue("a")}),
			expectedDiagnostics: duplicate(`"a"`),
		},
		"unknown values": {
			val: types.ListValueMust(types.StringType, []attr.Value{types.StringUnknown(), types.StringUnknown()}),
		},
		"null values duplicate": {
			val:                 types.ListValueMust(types.StringType, []attr.Value{types.StringNull(), types.StringNull()}),
			expectedDiagnostics: duplicate("<null>"),
		},
		"objects with unknown attributes": {
			val: targetGroups(targetGroup(types.StringUnknown(), 1), targetGroup(types.StringUnknown(), 1)),
		},
		"object with unknown attribute and known object": {
			val: targetGroups(targetGroup(types.StringUnknown(), 1), targetGroup(types.StringValue("arn"), 1)),
		},
		"known objects duplicate": {
			val: targetGroups(
				targetGroup(types.StringUnknown(), 1),
				targetGroup(types.StringValue("arn"), 1),
				targetGroup(types.StringUnknown(), 1),
				targetGroup(types.StringValue("arn"), 1),
			),
			expectedDiagnostics: duplicate(`{"target_group_arn":"arn","weight":1}`),
		},
		"lists with unknown elements": {
			val: types.ListValueMust(types.ListType{ElemType: types.StringType}, []attr.Value{
				types.ListValueMust(types.StringType, []attr.Value{types.StringUnknown()}),
				types.ListValueMust(types.StringType, []attr.Value{types.StringUnknown()}),
			}),
		},
		"known lists duplicate": {
			val: types.ListValueMust(types.ListType{ElemType: types.StringType}, []attr.Value{
				types.ListValueMust(types.StringType, []attr.Value{types.StringValue("a")}),
				types.ListValueMust(types.StringType, []attr.Value{types.StringValue("a")}),
			}),
			expectedDiagnostics: duplicate(`["a"]`),
		},
	}

	for name, test := range tests {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			ctx := context.Background()

			request := validator.ListRequest{
				Path:           path.Root("test"),
				PathExpression: path.MatchRoot("test"),
				ConfigValue:    test.val,
			}
			response := validator.ListResponse{}
			fwvalidators.UniqueValues().ValidateList(ctx, request, &response)

			if diff := cmp.Diff(response.Diagnostics, test.expectedDiagnostics); diff != "" {
				t.Errorf("unexpected diagnostics difference: %s", diff)
			}
		})
	}
}
