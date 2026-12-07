// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package codegen

import (
	"reflect"
	"strings"
	"testing"

	cfschema "github.com/hashicorp/aws-cloudformation-resource-schema-sdk-go"
	"github.com/hashicorp/cli"
)

// JSON Schema minLength/maxLength count characters (code points), so the
// emitted validators must count runes rather than bytes.
func TestStringValidatorsCountCharacters(t *testing.T) {
	t.Parallel()

	stringType := cfschema.Type(cfschema.PropertyTypeString)
	min, max := 1, 200

	testCases := map[string]struct {
		minLength *int
		maxLength *int
		want      []string
	}{
		"at least": {minLength: &min, want: []string{"stringvalidator.UTF8LengthAtLeast(1)"}},
		"at most":  {maxLength: &max, want: []string{"stringvalidator.UTF8LengthAtMost(200)"}},
		"between":  {minLength: &min, maxLength: &max, want: []string{"stringvalidator.UTF8LengthBetween(1,200)"}},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			property := &cfschema.Property{Type: &stringType, MinLength: testCase.minLength, MaxLength: testCase.maxLength}

			_, got, err := stringValidators([]string{"Description"}, property)
			if err != nil {
				t.Fatalf("stringValidators() error = %v", err)
			}
			if !reflect.DeepEqual(got, testCase.want) {
				t.Errorf("stringValidators() = %v, want %v", got, testCase.want)
			}
		})
	}
}

// A list of lists of objects (AWS::CodeBuild::Project Triggers/FilterGroups,
// GitHub issue #3380) is emitted as a list attribute whose element type is a
// list of objects, and the object property names are recorded for translation.
func TestEmitterListOfList(t *testing.T) {
	t.Parallel()

	arrayType := cfschema.Type(cfschema.PropertyTypeArray)
	booleanType := cfschema.Type(cfschema.PropertyTypeBoolean)
	objectType := cfschema.Type(cfschema.PropertyTypeObject)
	stringType := cfschema.Type(cfschema.PropertyTypeString)

	testCases := map[string]struct {
		items          *cfschema.Property
		pathAwareNames bool
		wantType       string
		wantNames      map[string]string
		wantAttr       bool
		wantErr        string
	}{
		"primitive": {
			items:     &cfschema.Property{Type: &stringType},
			wantType:  `ElementType:types.ListType{ElemType:types.StringType}`,
			wantNames: map[string]string{"filter_groups": "FilterGroups"},
		},
		"object": {
			items: &cfschema.Property{
				Type: &objectType,
				Properties: map[string]*cfschema.Property{
					"Pattern":               {Type: &stringType},
					"ExcludeMatchedPattern": {Type: &booleanType},
				},
			},
			wantType: `ElementType:types.ListType{ElemType:types.ObjectType{AttrTypes:map[string]attr.Type{
"exclude_matched_pattern":types.BoolType,
"pattern":types.StringType,
}}}`,
			wantNames: map[string]string{
				"exclude_matched_pattern": "ExcludeMatchedPattern",
				"filter_groups":           "FilterGroups",
				"pattern":                 "Pattern",
			},
			wantAttr: true,
		},
		"object, path-aware names": {
			items: &cfschema.Property{
				Type:       &objectType,
				Properties: map[string]*cfschema.Property{"Pattern": {Type: &stringType}},
			},
			pathAwareNames: true,
			wantType: `ElementType:types.ListType{ElemType:types.ObjectType{AttrTypes:map[string]attr.Type{
"pattern":types.StringType,
}}}`,
			wantNames: map[string]string{
				"FilterGroups/pattern": "Pattern",
				"filter_groups":        "FilterGroups",
			},
			wantAttr: true,
		},
		"object with a non-primitive property": {
			items: &cfschema.Property{
				Type:       &objectType,
				Properties: map[string]*cfschema.Property{"Patterns": {Type: &arrayType, Items: &cfschema.Property{Type: &stringType}}},
			},
			wantErr: "FilterGroups is of unsupported type: list of array of object with array property Patterns",
		},
		"list of list of list": {
			items:   &cfschema.Property{Type: &arrayType, Items: &cfschema.Property{Type: &stringType}},
			wantErr: "FilterGroups is of unsupported type: list of array of array",
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			resource := &cfschema.Resource{
				Properties: map[string]*cfschema.Property{
					"FilterGroups": {Type: &arrayType, Items: &cfschema.Property{Type: &arrayType, Items: testCase.items}},
				},
			}

			var w strings.Builder
			names := make(map[string]string)
			emitter := Emitter{CfResource: resource, PathAwareNames: testCase.pathAwareNames, Ui: cli.NewMockUi(), Writer: &w}
			features, _, err := emitter.EmitRootPropertiesSchema("awscc_test_project", names)

			if testCase.wantErr != "" {
				if err == nil || err.Error() != testCase.wantErr {
					t.Fatalf("EmitRootPropertiesSchema() error = %v, want %q", err, testCase.wantErr)
				}
				return
			}
			if err != nil {
				t.Fatalf("EmitRootPropertiesSchema() error = %v", err)
			}
			if got := w.String(); !strings.Contains(got, testCase.wantType) {
				t.Errorf("emitted schema does not contain %s:\n%s", testCase.wantType, got)
			}
			if !reflect.DeepEqual(names, testCase.wantNames) {
				t.Errorf("attribute name map = %v, want %v", names, testCase.wantNames)
			}
			if features.UsesFrameworkAttr != testCase.wantAttr {
				t.Errorf("UsesFrameworkAttr = %t, want %t", features.UsesFrameworkAttr, testCase.wantAttr)
			}
		})
	}
}
