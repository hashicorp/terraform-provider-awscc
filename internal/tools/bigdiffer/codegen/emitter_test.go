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

// Arrays with uniqueItems and insertionOrder are emitted as lists validated by the
// provider's UniqueValues validator, which does not compare elements that contain
// unknown values. Computed-only attributes have no validators and must not import
// the validators package.
func TestUniqueItemsListValidator(t *testing.T) {
	t.Parallel()

	arrayType := cfschema.Type(cfschema.PropertyTypeArray)
	objectType := cfschema.Type(cfschema.PropertyTypeObject)
	stringType := cfschema.Type(cfschema.PropertyTypeString)
	uniqueItems, insertionOrder := true, true

	properties := map[string]*cfschema.Property{
		"Names": {
			Type:           &arrayType,
			UniqueItems:    &uniqueItems,
			InsertionOrder: &insertionOrder,
			Items:          &cfschema.Property{Type: &stringType},
		},
		"TargetGroups": {
			Type:           &arrayType,
			UniqueItems:    &uniqueItems,
			InsertionOrder: &insertionOrder,
			Items: &cfschema.Property{
				Type: &objectType,
				Properties: map[string]*cfschema.Property{
					"TargetGroupArn": {Type: &stringType},
				},
			},
		},
	}

	testCases := map[string]struct {
		readOnly   cfschema.PropertyJsonPointers
		wantCount  int
		wantImport bool
	}{
		"configurable": {wantCount: 2, wantImport: true},
		"one computed-only": {
			readOnly:   cfschema.PropertyJsonPointers{"/properties/TargetGroups"},
			wantCount:  1,
			wantImport: true,
		},
		"all computed-only": {
			readOnly: cfschema.PropertyJsonPointers{"/properties/Names", "/properties/TargetGroups"},
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			var code strings.Builder
			emitter := Emitter{
				CfResource: &cfschema.Resource{
					Properties:         properties,
					ReadOnlyProperties: testCase.readOnly,
				},
				Ui:     cli.NewMockUi(),
				Writer: &code,
			}

			features, _, err := emitter.EmitRootPropertiesSchema("awscc_test_test", map[string]string{})
			if err != nil {
				t.Fatalf("EmitRootPropertiesSchema() error = %v", err)
			}

			if got := strings.Count(code.String(), "fwvalidators.UniqueValues()"); got != testCase.wantCount {
				t.Errorf("fwvalidators.UniqueValues() emitted %d times, want %d", got, testCase.wantCount)
			}
			if strings.Contains(code.String(), "listvalidator.UniqueValues()") {
				t.Errorf("listvalidator.UniqueValues() emitted")
			}
			if features.UsesInternalValidatorsPackage != testCase.wantImport {
				t.Errorf("UsesInternalValidatorsPackage = %t, want %t", features.UsesInternalValidatorsPackage, testCase.wantImport)
			}
		})
	}
}
