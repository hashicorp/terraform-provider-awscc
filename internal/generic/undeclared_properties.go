// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package generic

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"strings"

	"github.com/aws/aws-sdk-go-v2/aws"
	"github.com/aws/aws-sdk-go-v2/service/cloudcontrol"
	"github.com/hashicorp/terraform-plugin-framework/diag"
	"github.com/hashicorp/terraform-plugin-log/tflog"
)

// undeclaredReadModelProperties lists, by CloudFormation type name, top-level properties that
// the type's read handler returns although the resource schema does not declare them, and that
// the type's update handler rejects.
//
// Cloud Control builds an update's desired state by applying the patch document to the current
// read model, so such a property reaches the update handler on every update. The provider only
// knows declared properties and never mentions it in a patch.
//
// Each entry works around a defect in the AWS resource handler. Remove it once AWS fixes the
// handler or declares the property in the schema; the workaround is a no-op by then.
var undeclaredReadModelProperties = map[string][]string{
	// "Setting SuspendedProcesses is currently not available."
	// https://github.com/hashicorp/terraform-provider-awscc/issues/3440
	"AWS::AutoScaling::AutoScalingGroup": {"SuspendedProcesses"},
}

// removeUndeclaredReadModelProperties returns patch with a "remove" operation prepended for each
// of the resource type's undeclaredReadModelProperties that the current read model holds with an
// empty value. It reads the resource only for types with such properties.
func (r *genericResource) removeUndeclaredReadModelProperties(ctx context.Context, conn *cloudcontrol.Client, id, patch string) (string, diag.Diagnostics) {
	var diags diag.Diagnostics

	properties := r.undeclaredProperties(undeclaredReadModelProperties[r.cfTypeName])
	if len(properties) == 0 {
		return patch, diags
	}

	description, err := r.describe(ctx, conn, id)
	if err != nil {
		diags.Append(ServiceOperationErrorDiag("Cloud Control API", "GetResource", err))
		return patch, diags
	}
	if description == nil {
		diags.Append(ServiceOperationEmptyResultDiag("Cloud Control API", "GetResource"))
		return patch, diags
	}

	patch, removed, err := prependEmptyPropertyRemovals(patch, aws.ToString(description.Properties), properties)
	if err != nil {
		diags.AddError(
			"Creation Of JSON Patch Unsuccessful",
			fmt.Sprintf("Unable to create a JSON Patch for resource update. This is typically an error with the Terraform provider implementation. Original Error: %s", err.Error()),
		)
		return patch, diags
	}

	if len(removed) > 0 {
		tflog.Debug(ctx, "Removing undeclared read model properties from update", map[string]any{
			"cfTypeName": r.cfTypeName,
			"properties": removed,
		})
	}

	return patch, diags
}

// undeclaredProperties returns those of properties that are not top-level properties of the
// resource schema. A declared property is managed through its attribute.
func (r *genericResource) undeclaredProperties(properties []string) []string {
	var undeclared []string

	for _, property := range properties {
		declared := false
		for tfName := range r.tfSchema.Attributes {
			if r.tfToCfNameMap[tfName] == property {
				declared = true
				break
			}
		}
		if !declared {
			undeclared = append(undeclared, property)
		}
	}

	return undeclared
}

// prependEmptyPropertyRemovals prepends a JSON Patch "remove" operation to patch for each of
// properties that is a top-level member of model (a Cloud Control resource model) with an empty
// value (null, [] or {}), and returns the new patch and the properties removed.
//
// Absent properties are skipped, as removing a missing member is an error. Non-empty values are
// left alone: dropping them from the desired state could change the resource once the handler
// supports the property.
func prependEmptyPropertyRemovals(patch, model string, properties []string) (string, []string, error) {
	var members map[string]json.RawMessage
	if err := json.Unmarshal([]byte(model), &members); err != nil {
		return patch, nil, fmt.Errorf("parsing resource model: %w", err)
	}

	var operations []json.RawMessage
	if err := json.Unmarshal([]byte(patch), &operations); err != nil {
		return patch, nil, fmt.Errorf("parsing patch document: %w", err)
	}

	var removed []string
	var removals []json.RawMessage
	for _, property := range properties {
		value, ok := members[property]
		if !ok || !isEmptyJSONValue(value) {
			continue
		}

		b, err := json.Marshal(map[string]string{"op": "remove", "path": "/" + escapeJSONPointerToken(property)})
		if err != nil {
			return patch, nil, err
		}
		removals = append(removals, b)
		removed = append(removed, property)
	}

	if len(removals) == 0 {
		return patch, nil, nil
	}

	b, err := json.Marshal(append(removals, operations...))
	if err != nil {
		return patch, nil, err
	}

	return string(b), removed, nil
}

// isEmptyJSONValue returns whether v is null, an empty array or an empty object.
func isEmptyJSONValue(v json.RawMessage) bool {
	var compact bytes.Buffer
	if err := json.Compact(&compact, v); err != nil {
		return false
	}

	switch compact.String() {
	case "null", "[]", "{}":
		return true
	default:
		return false
	}
}

// escapeJSONPointerToken escapes a JSON Pointer reference token (RFC 6901).
func escapeJSONPointerToken(s string) string {
	return strings.NewReplacer("~", "~0", "/", "~1").Replace(s)
}
