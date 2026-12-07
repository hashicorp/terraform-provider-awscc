// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package generic

import (
	"context"
	"testing"

	"github.com/google/go-cmp/cmp"
	"github.com/hashicorp/terraform-plugin-framework/attr"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/types"
	"github.com/hashicorp/terraform-plugin-go/tftypes"
)

// TestTranslateListOfListOfObject verifies that a list of lists of objects
// (AWS::CodeBuild::Project Triggers/FilterGroups, GitHub issue #3380) round-trips
// between Terraform and Cloud Control, with the object keys renamed in both
// directions, using either the flat or the path-aware attribute name map.
func TestTranslateListOfListOfObject(t *testing.T) {
	filterType := tftypes.Object{AttributeTypes: map[string]tftypes.Type{
		"exclude_matched_pattern": tftypes.Bool,
		"pattern":                 tftypes.String,
		"type":                    tftypes.String,
	}}
	groupType := tftypes.List{ElementType: filterType}
	triggersType := tftypes.Object{AttributeTypes: map[string]tftypes.Type{
		"filter_groups": tftypes.List{ElementType: groupType},
	}}
	rootType := tftypes.Object{AttributeTypes: map[string]tftypes.Type{
		"triggers": triggersType,
	}}

	testSchema := schema.Schema{
		Attributes: map[string]schema.Attribute{
			"triggers": schema.SingleNestedAttribute{
				Optional: true,
				Attributes: map[string]schema.Attribute{
					"filter_groups": schema.ListAttribute{
						Optional: true,
						ElementType: types.ListType{ElemType: types.ObjectType{AttrTypes: map[string]attr.Type{
							"exclude_matched_pattern": types.BoolType,
							"pattern":                 types.StringType,
							"type":                    types.StringType,
						}}},
					},
				},
			},
		},
	}

	filter := func(typ, pattern string, exclude any) tftypes.Value {
		return tftypes.NewValue(filterType, map[string]tftypes.Value{
			"exclude_matched_pattern": tftypes.NewValue(tftypes.Bool, exclude),
			"pattern":                 tftypes.NewValue(tftypes.String, pattern),
			"type":                    tftypes.NewValue(tftypes.String, typ),
		})
	}
	value := tftypes.NewValue(rootType, map[string]tftypes.Value{
		"triggers": tftypes.NewValue(triggersType, map[string]tftypes.Value{
			"filter_groups": tftypes.NewValue(tftypes.List{ElementType: groupType}, []tftypes.Value{
				tftypes.NewValue(groupType, []tftypes.Value{
					filter("EVENT", "PUSH", false),
					filter("HEAD_REF", "^refs/heads/main$", nil),
				}),
			}),
		}),
	})
	model := map[string]any{
		"Triggers": map[string]any{
			"FilterGroups": []any{
				[]any{
					map[string]any{"Type": "EVENT", "Pattern": "PUSH", "ExcludeMatchedPattern": false},
					map[string]any{"Type": "HEAD_REF", "Pattern": "^refs/heads/main$"},
				},
			},
		},
	}

	testCases := map[string]struct {
		toCloudControl toCloudControl
		toTerraform    toTerraform
	}{
		"flat": {
			toCloudControl: toCloudControl{tfToCfNameMap: map[string]string{
				"exclude_matched_pattern": "ExcludeMatchedPattern",
				"filter_groups":           "FilterGroups",
				"pattern":                 "Pattern",
				"triggers":                "Triggers",
				"type":                    "Type",
			}},
			toTerraform: toTerraform{cfToTfNameMap: map[string]string{
				"ExcludeMatchedPattern": "exclude_matched_pattern",
				"FilterGroups":          "filter_groups",
				"Pattern":               "pattern",
				"Triggers":              "triggers",
				"Type":                  "type",
			}},
		},
		"path-aware": {
			toCloudControl: toCloudControl{pathAwareNames: true, pathTfToCfNameMap: map[string]string{
				"Triggers/FilterGroups/exclude_matched_pattern": "ExcludeMatchedPattern",
				"Triggers/FilterGroups/pattern":                 "Pattern",
				"Triggers/FilterGroups/type":                    "Type",
				"Triggers/filter_groups":                        "FilterGroups",
				"triggers":                                      "Triggers",
			}},
			toTerraform: toTerraform{pathAwareNames: true, pathCfToTfNameMap: map[string]string{
				"Triggers/FilterGroups/ExcludeMatchedPattern": "exclude_matched_pattern",
				"Triggers/FilterGroups/Pattern":               "pattern",
				"Triggers/FilterGroups/Type":                  "type",
				"Triggers/FilterGroups":                       "filter_groups",
				"Triggers":                                    "triggers",
			}},
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			got, err := testCase.toCloudControl.AsRaw(context.TODO(), &testSchema, value)
			if err != nil {
				t.Fatalf("translating to Cloud Control: %s", err)
			}
			if diff := cmp.Diff(model, got); diff != "" {
				t.Errorf("translating to Cloud Control: unexpected diff (-want, +got): %s", diff)
			}

			back, err := testCase.toTerraform.FromRaw(context.TODO(), &testSchema, model)
			if err != nil {
				t.Fatalf("translating to Terraform: %s", err)
			}
			if !back.Equal(value) {
				t.Errorf("translating to Terraform: got %s, want %s", back, value)
			}
		})
	}
}
