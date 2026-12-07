// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package validators

import (
	"context"
	"fmt"

	"github.com/hashicorp/terraform-plugin-framework/attr"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
)

// UniqueValues returns a validator which ensures that a list contains no duplicate elements.
// It behaves like listvalidator.UniqueValues, except that elements which contain unknown values,
// such as an object with an attribute that is known only after apply, are not compared.
// listvalidator.UniqueValues (terraform-plugin-framework-validators v0.19.0) compares them with
// Equal, which treats two unknown values as equal, and so reports distinct values as duplicates.
// Use listvalidator.UniqueValues again once the module includes the fix.
func UniqueValues() validator.List {
	return uniqueValuesValidator{}
}

type uniqueValuesValidator struct{}

func (uniqueValuesValidator) Description(context.Context) string {
	return "all values must be unique"
}

func (v uniqueValuesValidator) MarkdownDescription(ctx context.Context) string {
	return v.Description(ctx)
}

func (uniqueValuesValidator) ValidateList(ctx context.Context, request validator.ListRequest, response *validator.ListResponse) {
	if request.ConfigValue.IsNull() || request.ConfigValue.IsUnknown() {
		return
	}

	elements := request.ConfigValue.Elements()

	for indexOuter, elementOuter := range elements {
		// Only evaluate fully known values for duplicates.
		if !isFullyKnown(ctx, elementOuter) {
			continue
		}

		for _, elementInner := range elements[indexOuter+1:] {
			if !isFullyKnown(ctx, elementInner) || !elementInner.Equal(elementOuter) {
				continue
			}

			response.Diagnostics.AddAttributeError(
				request.Path,
				"Duplicate List Value",
				fmt.Sprintf("This attribute contains duplicate values of: %s", elementInner),
			)
		}
	}
}

// isFullyKnown returns whether the value and every value nested within it are known.
func isFullyKnown(ctx context.Context, value attr.Value) bool {
	if value.IsUnknown() {
		return false
	}

	tfValue, err := value.ToTerraformValue(ctx)
	if err != nil {
		return false
	}

	return tfValue.IsFullyKnown()
}
