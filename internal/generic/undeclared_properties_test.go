// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package generic

import (
	"encoding/json"
	"reflect"
	"testing"

	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
)

func Test_prependEmptyPropertyRemovals(t *testing.T) {
	t.Parallel()

	testCases := map[string]struct {
		patch       string
		model       string
		properties  []string
		want        string
		wantRemoved []string
		wantErr     bool
	}{
		"empty list in the read model": {
			patch:       `[{"op":"replace","path":"/MaxSize","value":"2"}]`,
			model:       `{"AutoScalingGroupName":"g","MaxSize":"1","SuspendedProcesses":[]}`,
			properties:  []string{"SuspendedProcesses"},
			want:        `[{"op":"remove","path":"/SuspendedProcesses"},{"op":"replace","path":"/MaxSize","value":"2"}]`,
			wantRemoved: []string{"SuspendedProcesses"},
		},
		"null and empty object": {
			patch:       `[]`,
			model:       `{"A":null,"B":{ }}`,
			properties:  []string{"A", "B"},
			want:        `[{"op":"remove","path":"/A"},{"op":"remove","path":"/B"}]`,
			wantRemoved: []string{"A", "B"},
		},
		"non-empty value is kept": {
			patch:      `[{"op":"replace","path":"/Cooldown","value":"120"}]`,
			model:      `{"SuspendedProcesses":["AZRebalance"]}`,
			properties: []string{"SuspendedProcesses"},
			want:       `[{"op":"replace","path":"/Cooldown","value":"120"}]`,
		},
		"property absent from the read model": {
			patch:      `[{"op":"replace","path":"/MaxSize","value":"2"}]`,
			model:      `{"AutoScalingGroupName":"g","MaxSize":"1"}`,
			properties: []string{"SuspendedProcesses"},
			want:       `[{"op":"replace","path":"/MaxSize","value":"2"}]`,
		},
		"order of properties is kept and absent ones skipped": {
			patch:       `[{"op":"add","path":"/Tags/0","value":{"Key":"k","Value":"v"}}]`,
			model:       `{"A":[],"C":[]}`,
			properties:  []string{"C", "B", "A"},
			want:        `[{"op":"remove","path":"/C"},{"op":"remove","path":"/A"},{"op":"add","path":"/Tags/0","value":{"Key":"k","Value":"v"}}]`,
			wantRemoved: []string{"C", "A"},
		},
		"nested member of the same name": {
			patch:      `[{"op":"replace","path":"/MaxSize","value":"2"}]`,
			model:      `{"MixedInstancesPolicy":{"SuspendedProcesses":[]}}`,
			properties: []string{"SuspendedProcesses"},
			want:       `[{"op":"replace","path":"/MaxSize","value":"2"}]`,
		},
		"JSON Pointer escaping": {
			patch:       `[]`,
			model:       `{"a/b~c":[]}`,
			properties:  []string{"a/b~c"},
			want:        `[{"op":"remove","path":"/a~1b~0c"}]`,
			wantRemoved: []string{"a/b~c"},
		},
		"invalid model": {
			patch:      `[]`,
			model:      `[]`,
			properties: []string{"SuspendedProcesses"},
			wantErr:    true,
		},
		"invalid patch": {
			patch:      `{}`,
			model:      `{"SuspendedProcesses":[]}`,
			properties: []string{"SuspendedProcesses"},
			wantErr:    true,
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			got, removed, err := prependEmptyPropertyRemovals(testCase.patch, testCase.model, testCase.properties)

			if testCase.wantErr {
				if err == nil {
					t.Fatalf("expected an error, got %s", got)
				}
				return
			}
			if err != nil {
				t.Fatalf("unexpected error: %s", err)
			}

			var gotValue, wantValue any
			if err := json.Unmarshal([]byte(got), &gotValue); err != nil {
				t.Fatalf("invalid patch %s: %s", got, err)
			}
			if err := json.Unmarshal([]byte(testCase.want), &wantValue); err != nil {
				t.Fatalf("invalid expected patch %s: %s", testCase.want, err)
			}
			if !reflect.DeepEqual(gotValue, wantValue) {
				t.Errorf("patch: got %s, want %s", got, testCase.want)
			}
			if !reflect.DeepEqual(removed, testCase.wantRemoved) {
				t.Errorf("removed: got %v, want %v", removed, testCase.wantRemoved)
			}
		})
	}
}

func Test_genericResource_undeclaredProperties(t *testing.T) {
	t.Parallel()

	testCases := map[string]struct {
		attributes map[string]string // Terraform attribute name to CloudFormation property name
		properties []string
		want       []string
	}{
		"property not in the schema": {
			attributes: map[string]string{"max_size": "MaxSize"},
			properties: []string{"SuspendedProcesses"},
			want:       []string{"SuspendedProcesses"},
		},
		"property declared by the schema": {
			attributes: map[string]string{"max_size": "MaxSize", "suspended_processes": "SuspendedProcesses"},
			properties: []string{"SuspendedProcesses"},
		},
		"no properties": {
			attributes: map[string]string{"max_size": "MaxSize"},
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			r := &genericResource{
				tfSchema:      schema.Schema{Attributes: map[string]schema.Attribute{}},
				tfToCfNameMap: testCase.attributes,
			}
			for tfName := range testCase.attributes {
				r.tfSchema.Attributes[tfName] = schema.StringAttribute{Optional: true}
			}

			if got := r.undeclaredProperties(testCase.properties); !reflect.DeepEqual(got, testCase.want) {
				t.Errorf("got %v, want %v", got, testCase.want)
			}
		})
	}
}
