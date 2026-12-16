// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package codegen

import (
	"crypto/sha256"
	"fmt"
	"io"
	"regexp"
	"slices"
	"sort"
	"strconv"
	"strings"

	cfschema "github.com/hashicorp/aws-cloudformation-resource-schema-sdk-go"
	"github.com/hashicorp/cli"
	tfmaps "github.com/hashicorp/terraform-provider-awscc/internal/maps"
	"github.com/hashicorp/terraform-provider-awscc/internal/tools/bigdiffer/naming"
)

// Features of the emitted code.
type Features struct {
	HasRequiredRootProperty       bool // At least one root property is required.
	HasUpdatableProperty          bool // At least one property can be updated.
	HasValidator                  bool // At least one validator.
	UsesFrameworkAttr             bool // Uses a type from the terraform-plugin-framework/attr package.
	UsesFrameworkTypes            bool // Uses a type from the terraform-plugin-framework/types package.
	UsesFrameworkJSONTypes        bool // Uses a type from the terraform-plugin-framework-jsontypes/jsontypes package.
	UsesFrameworkTimeTypes        bool // Uses a type from the terraform-plugin-framework-timetypes/timetypes package.
	UsesInternalDefaultsPackage   bool // Uses a function from the internal/defaults package.
	UsesInternalValidatorsPackage bool // Uses a function from the internal/validators package.
	UsesRegexpInValidation        bool // Uses a type from the Go standard regexp package for attribute validation.

	FrameworkDefaultsPackages     []string // Package names for any terraform-plugin-framework/resource/schema default values. May contain duplicates.
	FrameworkPlanModifierPackages []string // Package names for any terraform-plugin-framework plan modifiers. May contain duplicates.
	FrameworkValidatorsPackages   []string // Package names for any terraform-plugin-framework-validators validators. May contain duplicates.
}

func (f Features) LogicalOr(features Features) Features {
	var result Features

	result.FrameworkDefaultsPackages = slices.Clone(f.FrameworkDefaultsPackages)
	result.FrameworkDefaultsPackages = append(result.FrameworkDefaultsPackages, features.FrameworkDefaultsPackages...)
	result.FrameworkPlanModifierPackages = slices.Clone(f.FrameworkPlanModifierPackages)
	result.FrameworkPlanModifierPackages = append(result.FrameworkPlanModifierPackages, features.FrameworkPlanModifierPackages...)
	result.FrameworkValidatorsPackages = slices.Clone(f.FrameworkValidatorsPackages)
	result.FrameworkValidatorsPackages = append(result.FrameworkValidatorsPackages, features.FrameworkValidatorsPackages...)
	result.HasRequiredRootProperty = f.HasRequiredRootProperty || features.HasRequiredRootProperty
	result.HasUpdatableProperty = f.HasUpdatableProperty || features.HasUpdatableProperty
	result.HasValidator = f.HasValidator || features.HasValidator
	result.UsesInternalDefaultsPackage = f.UsesInternalDefaultsPackage || features.UsesInternalDefaultsPackage
	result.UsesInternalValidatorsPackage = f.UsesInternalValidatorsPackage || features.UsesInternalValidatorsPackage
	result.UsesFrameworkAttr = f.UsesFrameworkAttr || features.UsesFrameworkAttr
	result.UsesFrameworkTypes = f.UsesFrameworkTypes || features.UsesFrameworkTypes
	result.UsesFrameworkJSONTypes = f.UsesFrameworkJSONTypes || features.UsesFrameworkJSONTypes
	result.UsesFrameworkTimeTypes = f.UsesFrameworkTimeTypes || features.UsesFrameworkTimeTypes
	result.UsesRegexpInValidation = f.UsesRegexpInValidation || features.UsesRegexpInValidation

	return result
}

var (
	tfMetaArguments = []string{
		"count",
		"depends_on",
		"for_each",
		"lifecycle",
		// Mapped to "provider_name".
		// "provider",
	}
)

const attributeFunctionHashBytes = 12

type Emitter struct {
	CfResource   *cfschema.Resource
	IsDataSource bool
	// PathAwareNames emits a path-keyed attribute name map ("CfParentPath/tfAttr"
	// -> CfPropertyName) instead of a flat one, bypassing the same-short-name
	// collision check emitSchema otherwise enforces. Opt-in per resource via
	// path_aware_attribute_names in all_schemas.hcl (PR 3284, issue #3019: two
	// CloudFormation properties that normalize to the same Terraform attribute
	// name at different nesting levels, e.g. AWS::SageMaker::Cluster's
	// FsxLustreConfig/FSxLustreConfig).
	PathAwareNames bool
	Ui             cli.Ui
	Writer         io.Writer
	// Deduplicate enables the shared-attribute-helper emission introduced in
	// #3270. It is only needed for depth-limited (de-recursed) schemas whose
	// inline form would exceed the Go compiler's per-function limits. When
	// false, attributes are emitted inline exactly as they were before #3270.
	Deduplicate        bool
	attributeFunctions *attributeFunctionRegistry
}

type parent struct {
	computedAndOptional bool
	computedOnly        bool
	path                []string
	reqd                interface {
		IsRequired(name string) bool
	}
}

type attributeFunction struct {
	body string
	name string
}

type attributeFunctionRegistry struct {
	functionsByBody map[string]attributeFunction
	functionsByName map[string]attributeFunction
	scope           string
}

func newAttributeFunctionRegistry(tfType string, isDataSource bool) *attributeFunctionRegistry {
	scope := tfType + "\x00resource"
	if isDataSource {
		scope = tfType + "\x00data-source"
	}

	return &attributeFunctionRegistry{
		functionsByBody: make(map[string]attributeFunction),
		functionsByName: make(map[string]attributeFunction),
		scope:           scope,
	}
}

func (r *attributeFunctionRegistry) register(body string) (string, error) {
	if function, ok := r.functionsByBody[body]; ok {
		return function.name, nil
	}

	hash := sha256.Sum256([]byte(r.scope + "\x00" + body))
	// Keep generated call sites compact. The registry still rejects a collision.
	name := fmt.Sprintf("schemaAttribute%x", hash[:attributeFunctionHashBytes])
	if function, ok := r.functionsByName[name]; ok {
		return "", fmt.Errorf("schema attribute function hash collision between %q and %q", function.body, body)
	}

	function := attributeFunction{
		body: body,
		name: name,
	}
	r.functionsByBody[body] = function
	r.functionsByName[name] = function

	return name, nil
}

func (r *attributeFunctionRegistry) render() string {
	names := tfmaps.Keys(r.functionsByName)
	sort.Strings(names)

	var w strings.Builder
	for _, name := range names {
		function := r.functionsByName[name]
		fprintf(&w, "func %s() schema.Attribute {\n", function.name)
		fprintf(&w, "return (\n%s)\n", function.body)
		fprintf(&w, "}\n\n")
	}

	return w.String()
}

// EmitRootPropertiesSchema emits a CloudFormation resource's root schema (the
// map of root property names to Attributes) and returns the code features and
// the deduplicated top-level attribute function declarations.
func (e Emitter) EmitRootPropertiesSchema(tfType string, attributeNameMap map[string]string) (Features, string, error) {
	var features Features

	if e.Deduplicate {
		e.attributeFunctions = newAttributeFunctionRegistry(tfType, e.IsDataSource)
	}

	cfResource := e.CfResource
	features, err := e.emitSchema(tfType, attributeNameMap, parent{reqd: cfResource}, cfResource.Properties)

	if err != nil {
		return features, "", err
	}

	for name := range cfResource.Properties {
		for _, tfMetaArgument := range tfMetaArguments {
			if naming.CloudFormationPropertyToTerraformAttribute(name) == tfMetaArgument {
				return features, "", fmt.Errorf("top-level property %s conflicts with Terraform meta-argument: %s", name, tfMetaArgument)
			}
		}

		if cfResource.IsRequired(name) {
			features.HasRequiredRootProperty = true
		}
	}

	var attributeFunctions string
	if e.attributeFunctions != nil {
		attributeFunctions = e.attributeFunctions.render()
	}

	return features, attributeFunctions, nil
}

// emitAttribute emits one CloudFormation property as a Plugin Framework
// Attribute.
func (e Emitter) emitAttribute(tfType string, attributeNameMap map[string]string, path []string, name string, property *cfschema.Property, required, parentComputedOnly, parentComputedAndOptional bool) (Features, error) {
	var features Features
	var validators []string
	var planModifiers []string
	var fwPlanModifierPackage, fwPlanModifierType, fwValidatorType string

	createOnly := e.CfResource.CreateOnlyProperties.ContainsPath(path)
	readOnly := e.CfResource.ReadOnlyProperties.ContainsPath(path)
	writeOnly := e.CfResource.WriteOnlyProperties.ContainsPath(path)
	hasDefaultValue := property.Default != nil

	if readOnly && required {
		e.warnf("%s is ReadOnly and Required", strings.Join(path, "/"))
	}
	if readOnly && writeOnly {
		e.warnf("%s is ReadOnly and WriteOnly", strings.Join(path, "/"))
	}

	var optional, computed bool

	if required && hasDefaultValue {
		e.warnf("%s is Required and has a default value. Emitting as Computed,Optional", strings.Join(path, "/"))

		required = false
		optional = true
	}

	if !required && !readOnly {
		optional = true
	}

	if (readOnly || createOnly) && !required {
		computed = true
	}

	if hasDefaultValue && !computed {
		computed = true
	}

	// All Optional attributes are also Computed.
	if optional && !computed {
		computed = true
	}

	// If our parent is Computed-only then so are we.
	if parentComputedOnly {
		required = false
		optional = false
		computed = true
	}

	var setNotNullValidator bool
	if required && parentComputedAndOptional {
		required = false
		optional = true
		computed = true
		setNotNullValidator = true
	}

	computedOnly := computed && !optional
	computedAndOptional := computed && optional

	switch propertyType := property.Type.String(); propertyType {
	//
	// Primitive types.
	//
	case cfschema.PropertyTypeBoolean:
		e.printf("schema.BoolAttribute{/*START ATTRIBUTE*/\n")
		fwPlanModifierPackage = "boolplanmodifier"
		fwPlanModifierType = "Bool"
		fwValidatorType = "Bool"

	case cfschema.PropertyTypeInteger:
		e.printf("schema.Int64Attribute{/*START ATTRIBUTE*/\n")
		fwPlanModifierPackage = "int64planmodifier"
		fwPlanModifierType = "Int64"
		fwValidatorType = "Int64"

		if f, v, err := integerValidators(path, property); err != nil {
			return features, err
		} else if len(v) > 0 {
			features = features.LogicalOr(f)
			validators = append(validators, v...)
		}

	case cfschema.PropertyTypeNumber:
		e.printf("schema.Float64Attribute{/*START ATTRIBUTE*/\n")
		fwPlanModifierPackage = "float64planmodifier"
		fwPlanModifierType = "Float64"
		fwValidatorType = "Float64"

		if f, v, err := numberValidators(path, property); err != nil {
			return features, err
		} else if len(v) > 0 {
			features = features.LogicalOr(f)
			validators = append(validators, v...)
		}

	case cfschema.PropertyTypeString:
		e.printf("schema.StringAttribute{/*START ATTRIBUTE*/\n")

		if f, c, err := stringCustomType(path, property); err != nil {
			return features, err
		} else if c != "" {
			features = features.LogicalOr(f)
			e.printf("CustomType:%s,\n", c)
		}

		fwPlanModifierPackage = "stringplanmodifier"
		fwPlanModifierType = "String"
		fwValidatorType = "String"

		if f, v, err := stringValidators(path, property); err != nil {
			return features, err
		} else if len(v) > 0 {
			features = features.LogicalOr(f)
			validators = append(validators, v...)
		}

	//
	// Complex types.
	//
	case cfschema.PropertyTypeArray:
		arrayType := aggregateType(property)

		if arrayType == aggregateSet {
			//
			// Set.
			//
			var elementType string
			var validatorsGenerator primitiveValidatorsGenerator

			fwPlanModifierPackage = "setplanmodifier"
			fwPlanModifierType = "Set"
			fwValidatorType = "Set"

			switch itemType := property.Items.Type.String(); itemType {
			case cfschema.PropertyTypeBoolean:
				elementType = "types.BoolType"

			case cfschema.PropertyTypeInteger:
				elementType = "types.Int64Type"
				validatorsGenerator = integerValidators

			case cfschema.PropertyTypeNumber:
				elementType = "types.Float64Type"
				validatorsGenerator = numberValidators

			case cfschema.PropertyTypeString:
				if f, c, err := stringCustomType(path, property.Items); err != nil {
					return features, err
				} else if c != "" {
					features = features.LogicalOr(f)
					elementType = c
				} else {
					elementType = "types.StringType"
				}

				validatorsGenerator = stringValidators

			case cfschema.PropertyTypeObject:
				if len(property.Items.PatternProperties) > 0 {
					return features, unsupportedTypeError(path, "set of key-value map")
				}

				if len(property.Items.Properties) == 0 {
					return features, unsupportedTypeError(path, "set of undefined schema")
				}

				e.printf("schema.SetNestedAttribute{/*START ATTRIBUTE*/\n")
				e.printf("NestedObject: schema.NestedAttributeObject{/*START NESTED OBJECT*/\n")
				e.printf("Attributes:")

				f, err := e.emitSchema(
					tfType,
					attributeNameMap,
					parent{
						computedAndOptional: computedAndOptional,
						computedOnly:        computedOnly,
						path:                path,
						reqd:                property.Items,
					},
					property.Items.Properties)

				if err != nil {
					return features, err
				}

				features = features.LogicalOr(f)

				e.printf(",\n")
				e.printf("}/*END NESTED OBJECT*/,\n")

				if v, err := setLengthValidator(path, property); err != nil {
					return features, err
				} else if v != "" {
					validators = append(validators, v)
					features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "setvalidator")
				}

			default:
				return features, unsupportedTypeError(path, fmt.Sprintf("set of %s", itemType))
			}

			if elementType != "" {
				features.UsesFrameworkTypes = true

				e.printf("schema.SetAttribute{/*START ATTRIBUTE*/\n")
				e.printf("ElementType:%s,\n", elementType)

				if v, err := setLengthValidator(path, property); err != nil {
					return features, err
				} else if v != "" {
					validators = append(validators, v)
					features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "setvalidator")
				}

				if validatorsGenerator != nil {
					if f, v, err := validatorsGenerator(path, property.Items); err != nil {
						return features, err
					} else if len(v) > 0 {
						features = features.LogicalOr(f)

						w := &strings.Builder{}
						switch itemType := property.Items.Type.String(); itemType {
						case cfschema.PropertyTypeString:
							fprintf(w, "setvalidator.ValueStringsAre(\n")
						case cfschema.PropertyTypeInteger:
							fprintf(w, "setvalidator.ValueInt64sAre(\n")
						default:
							return features, fmt.Errorf("%s is of unsupported type for set item validation: %s", strings.Join(path, "/"), itemType)
						}
						for _, v := range v {
							fprintf(w, "%s,\n", v)
						}
						fprintf(w, ")")
						validators = append(validators, w.String())

						features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "setvalidator")
					}
				}
			}
		} else {
			//
			// List.
			//
			var elementType string
			var validatorsGenerator primitiveValidatorsGenerator

			fwPlanModifierPackage = "listplanmodifier"
			fwPlanModifierType = "List"
			fwValidatorType = "List"

			switch itemType := property.Items.Type.String(); itemType {
			case cfschema.PropertyTypeBoolean:
				elementType = "types.BoolType"

			case cfschema.PropertyTypeInteger:
				elementType = "types.Int64Type"
				validatorsGenerator = integerValidators

			case cfschema.PropertyTypeNumber:
				elementType = "types.Float64Type"
				validatorsGenerator = numberValidators

			case cfschema.PropertyTypeString:
				if f, c, err := stringCustomType(path, property.Items); err != nil {
					return features, err
				} else if c != "" {
					features = features.LogicalOr(f)
					elementType = c
				} else {
					elementType = "types.StringType"
				}

				validatorsGenerator = stringValidators
			case cfschema.PropertyTypeArray:
				if aggregateType(property.Items) == aggregateSet {
					switch nestedItemType := property.Items.Items.Type.String(); nestedItemType {
					case cfschema.PropertyTypeBoolean:
						elementType = "types.ListType{ElemType:types.BoolType}"
					case cfschema.PropertyTypeInteger:
						elementType = "types.ListType{ElemType:types.Int64Type}"
					case cfschema.PropertyTypeNumber:
						elementType = "types.ListType{ElemType:types.Float64Type}"
					case cfschema.PropertyTypeString:
						elementType = "types.ListType{ElemType:types.StringType}"
					case cfschema.PropertyTypeObject:
						if len(property.Items.Items.PatternProperties) > 0 {
							return features, unsupportedTypeError(path, "array of set of key-value map")
						}
						if len(property.Items.Items.Properties) == 0 {
							return features, unsupportedTypeError(path, "list of undefined schema")
						}

						var nestednestedProperty *cfschema.Property
						for _, value := range property.Items.Items.Properties {
							nestednestedProperty = value
							break
						}
						if nestednestedProperty == nil {
							return features, unsupportedTypeError(path, "list of set of undefined schema")
						}
						e.printf("schema.ListNestedAttribute{/*START ATTRIBUTE*/\n")
						e.printf("NestedObject: schema.NestedAttributeObject{/*START NESTED OBJECT*/\n")
						e.printf("Attributes:")
						f, err := e.emitSchema(
							tfType,
							attributeNameMap,
							parent{
								computedAndOptional: computedAndOptional,
								computedOnly:        computedOnly,
								path:                path,
								reqd:                nestednestedProperty.Items,
							},
							nestednestedProperty.Properties)
						if err != nil {
							return features, err
						}
						features = features.LogicalOr(f)
						e.printf(",\n")
						e.printf("}/*END NESTED OBJECT*/,\n")

					default:
						return features, unsupportedTypeError(path, fmt.Sprintf("list of set of %s", nestedItemType))
					}
					features.UsesFrameworkTypes = true
				} else {
					f, t, err := e.nestedListElementType(attributeNameMap, path, property.Items.Items)
					if err != nil {
						return features, err
					}
					features = features.LogicalOr(f)
					elementType = "types.ListType{ElemType:" + t + "}"
				}
				features.UsesFrameworkTypes = true
			case cfschema.PropertyTypeObject:
				if len(property.Items.PatternProperties) > 0 {
					// List of map
					var nestedPatternProperty *cfschema.Property
					for _, v := range property.Items.PatternProperties {
						nestedPatternProperty = v
						break
					}
					if nestedPatternProperty == nil {
						return features, unsupportedTypeError(path, "list of key-value map with no pattern")
					}
					switch nestedPatternProperty.Type.String() {
					case cfschema.PropertyTypeBoolean:
						elementType = "types.MapType{ElemType: types.BoolType}"
					case cfschema.PropertyTypeInteger:
						elementType = "types.MapType{ElemType: types.Int64Type}"
					case cfschema.PropertyTypeNumber:
						elementType = "types.MapType{ElemType: types.Float64Type}"
					case cfschema.PropertyTypeString:
						elementType = "types.MapType{ElemType: types.StringType}"
					default:
						return features, unsupportedTypeError(path, fmt.Sprintf("list of key-value map of %s", nestedPatternProperty.Type.String()))
					}
				} else if len(property.Items.Properties) == 0 {
					return features, unsupportedTypeError(path, "list of undefined schema")
				} else {
					e.printf("schema.ListNestedAttribute{/*START ATTRIBUTE*/\n")
					e.printf("NestedObject: schema.NestedAttributeObject{/*START NESTED OBJECT*/\n")
					e.printf("Attributes:")

					f, err := e.emitSchema(
						tfType,
						attributeNameMap,
						parent{
							computedAndOptional: computedAndOptional,
							computedOnly:        computedOnly,
							path:                path,
							reqd:                property.Items,
						},
						property.Items.Properties)

					if err != nil {
						return features, err
					}

					features = features.LogicalOr(f)

					e.printf(",\n")
					e.printf("}/*END NESTED OBJECT*/,\n")

					if v, err := listLengthValidator(path, property); err != nil {
						return features, err
					} else if v != "" {
						validators = append(validators, v)
						features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "listvalidator")
					}

					switch arrayType {
					case aggregateOrderedSet:
						validators = append(validators, "listvalidator.UniqueValues()")
						features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "listvalidator")
					case aggregateMultiset:
						planModifiers = append(planModifiers, "generic.Multiset()")
					}
				}

			default:
				return features, unsupportedTypeError(path, fmt.Sprintf("list of %s", itemType))
			}

			if elementType != "" {
				features.UsesFrameworkTypes = true

				e.printf("schema.ListAttribute{/*START ATTRIBUTE*/\n")
				e.printf("ElementType:%s,\n", elementType)

				if v, err := listLengthValidator(path, property); err != nil {
					return features, err
				} else if v != "" {
					validators = append(validators, v)
					features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "listvalidator")
				}

				switch arrayType {
				case aggregateOrderedSet:
					validators = append(validators, "listvalidator.UniqueValues()")
					features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "listvalidator")
				case aggregateMultiset:
					planModifiers = append(planModifiers, "generic.Multiset()")
				}

				if validatorsGenerator != nil {
					if f, v, err := validatorsGenerator(path, property.Items); err != nil {
						return features, err
					} else if len(v) > 0 {
						features = features.LogicalOr(f)

						w := &strings.Builder{}
						switch itemType := property.Items.Type.String(); itemType {
						case cfschema.PropertyTypeString:
							fprintf(w, "listvalidator.ValueStringsAre(\n")
						case cfschema.PropertyTypeInteger:
							fprintf(w, "listvalidator.ValueInt64sAre(\n")
						default:
							return features, fmt.Errorf("%s is of unsupported type for list item validation: %s", strings.Join(path, "/"), itemType)
						}
						for _, v := range v {
							fprintf(w, "%s,\n", v)
						}
						fprintf(w, ")")
						validators = append(validators, w.String())

						features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "listvalidator")
					}
				}
			}
		}

	case "":
		//
		// If the property has no specified type but has properties then assume it's an object.
		//
		fallthrough

	case cfschema.PropertyTypeObject:
		if patternProperties := property.PatternProperties; len(patternProperties) > 0 {
			//
			// Map.
			//
			if len(property.Properties) > 0 {
				return features, fmt.Errorf("%s has both Properties and PatternProperties", strings.Join(path, "/"))
			}

			fwPlanModifierPackage = "mapplanmodifier"
			fwPlanModifierType = "Map"
			fwValidatorType = "Map"

			// Sort the patterns to reduce diffs.
			patterns := tfmaps.Keys(patternProperties)
			sort.Strings(patterns)

			// Ignore all but the first pattern.
			pattern := patterns[0]
			patternProperty := patternProperties[pattern]

			e.printf("// Pattern: %q\n", pattern)
			switch propertyType := patternProperty.Type.String(); propertyType {
			//
			// Primitive types.
			//
			case cfschema.PropertyTypeBoolean:
				e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
				e.printf("ElementType:types.BoolType,\n")

				features.UsesFrameworkTypes = true

			case cfschema.PropertyTypeInteger:
				e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
				e.printf("ElementType:types.Int64Type,\n")

				features.UsesFrameworkTypes = true

			case cfschema.PropertyTypeNumber:
				e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
				e.printf("ElementType:types.Float64Type,\n")

				features.UsesFrameworkTypes = true

			case cfschema.PropertyTypeString:
				e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
				e.printf("ElementType:types.StringType,\n")

				features.UsesFrameworkTypes = true

			//
			// Complex types.
			//
			case cfschema.PropertyTypeArray:
				if aggregateType(patternProperty) == aggregateSet {
					switch itemType := patternProperty.Items.Type.String(); itemType {
					case cfschema.PropertyTypeBoolean:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.SetType{ElemType:types.BoolType},\n")

					case cfschema.PropertyTypeInteger:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/n")
						e.printf("ElementType:types.SetType{ElemType:types.Int64Type},\n")

					case cfschema.PropertyTypeNumber:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.SetType{ElemType:types.Float64Type},\n")

					case cfschema.PropertyTypeString:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.SetType{ElemType:types.StringType},\n")

					case cfschema.PropertyTypeObject:
						if nestedPatternProperties := patternProperty.Items.PatternProperties; len(nestedPatternProperties) > 0 {
							return features, unsupportedTypeError(path, "key-value map of key-value map")
						}
						if len(patternProperty.Items.Properties) == 0 {
							return features, unsupportedTypeError(path, "key-value map with empty pattern properties")
						}

						var nestedPatternProperty *cfschema.Property

						for _, v := range patternProperty.Items.Properties {
							nestedPatternProperty = v
							break
						}

						if nestedPatternProperty == nil {
							return features, unsupportedTypeError(path, "key-value map with empty pattern properties")
						}
						if len(nestedPatternProperty.PatternProperties) > 0 {
							return features, unsupportedTypeError(path, "key-value map of key-value map")
						}

						e.printf("schema.MapNestedAttribute{/*START ATTRIBUTE*/\n")
						e.printf("NestedObject: schema.NestedAttributeObject{/*START NESTED OBJECT*/\n")
						e.printf("Attributes:")

						f, err := e.emitSchema(
							tfType,
							attributeNameMap,
							parent{
								computedAndOptional: computedAndOptional,
								computedOnly:        computedOnly,
								path:                path,
								reqd:                nestedPatternProperty.Items,
							},
							patternProperty.Items.Properties)
						if err != nil {
							return features, err
						}
						features = features.LogicalOr(f)
						e.printf(",\n")
						e.printf("}/*END NESTED OBJECT*/,\n")

						if v, err := setLengthValidator(path, patternProperty); err != nil {
							return features, err
						} else if v != "" {
							validators = append(validators, v)
							features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "setvalidator")
						}
					default:
						return features, unsupportedTypeError(path, fmt.Sprintf("key-value map of set of %s", itemType))
					}

					features.UsesFrameworkTypes = true
				} else {
					switch itemType := patternProperty.Items.Type.String(); itemType {
					case cfschema.PropertyTypeBoolean:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.ListType{ElemType:types.BoolType},\n")

					case cfschema.PropertyTypeInteger:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.ListType{ElemType:types.Int64Type},\n")

					case cfschema.PropertyTypeNumber:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.ListType{ElemType:types.Float64Type},\n")

					case cfschema.PropertyTypeString:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.ListType{ElemType:types.StringType},\n")

					default:
						return features, unsupportedTypeError(path, fmt.Sprintf("key-value map of list of %s", itemType))
					}

					features.UsesFrameworkTypes = true
				}

			case cfschema.PropertyTypeObject:
				if len(patternProperty.PatternProperties) > 0 {
					// Map of Maps

					var nestedPatternProperty *cfschema.Property
					for _, v := range patternProperty.PatternProperties {
						nestedPatternProperty = v
						break
					}

					if nestedPatternProperty == nil {
						return features, unsupportedTypeError(path, "key-value map with empty pattern properties")
					}

					switch nestedPatternProperty.Type.String() {
					case cfschema.PropertyTypeBoolean:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.MapType{ElemType:types.BoolType},\n")
					case cfschema.PropertyTypeInteger:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.MapType{ElemType:types.Int64Type},\n")
					case cfschema.PropertyTypeNumber:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.MapType{ElemType:types.Float64Type},\n")
					case cfschema.PropertyTypeString:
						e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
						e.printf("ElementType:types.MapType{ElemType:types.StringType},\n")
					case cfschema.PropertyTypeArray:
						if nestedPatternProperty.Items == nil {
							return features, unsupportedTypeError(path, "key-value map of map of array with nil items")
						}
						itemType := nestedPatternProperty.Items.Type.String()
						if aggregateType(nestedPatternProperty) == aggregateSet {
							switch itemType {
							case cfschema.PropertyTypeBoolean:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.SetType{ElemType:types.BoolType}},\n")
							case cfschema.PropertyTypeInteger:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.SetType{ElemType:types.Int64Type}},\n")
							case cfschema.PropertyTypeNumber:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.SetType{ElemType:types.Float64Type}},\n")
							case cfschema.PropertyTypeString:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.SetType{ElemType:types.StringType}},\n")
							default:
								return features, unsupportedTypeError(path, fmt.Sprintf("key-value map of map of set of %s", itemType))
							}
						} else {
							switch itemType {
							case cfschema.PropertyTypeBoolean:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.ListType{ElemType:types.BoolType}},\n")
							case cfschema.PropertyTypeInteger:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.ListType{ElemType:types.Int64Type}},\n")
							case cfschema.PropertyTypeNumber:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.ListType{ElemType:types.Float64Type}},\n")
							case cfschema.PropertyTypeString:
								e.printf("schema.MapAttribute{/*START ATTRIBUTE*/\n")
								e.printf("ElementType:types.MapType{ElemType:types.ListType{ElemType:types.StringType}},\n")
							default:
								return features, unsupportedTypeError(path, fmt.Sprintf("key-value map of map of list of %s", itemType))
							}
						}
					default:
						return features, unsupportedTypeError(path, fmt.Sprintf("key-value map of map of %s", nestedPatternProperty.Type.String()))
					}
					features.UsesFrameworkTypes = true
				} else if len(patternProperty.Properties) == 0 {
					return features, unsupportedTypeError(path, "key-value map of undefined schema")
				} else {
					e.printf("schema.MapNestedAttribute{/*START ATTRIBUTE*/\n")
					e.printf("NestedObject: schema.NestedAttributeObject{/*START NESTED OBJECT*/\n")
					e.printf("Attributes:")

					f, err := e.emitSchema(
						tfType,
						attributeNameMap,
						parent{
							computedAndOptional: computedAndOptional,
							computedOnly:        computedOnly,
							path:                path,
							reqd:                property.Items,
						},
						patternProperty.Properties)

					if err != nil {
						return features, err
					}

					features = features.LogicalOr(f)

					if !e.IsDataSource {
						if patternProperty.MinItems != nil {
							return features, fmt.Errorf("%s has unsupported MinItems", strings.Join(path, "/"))
						}
						if patternProperty.MaxItems != nil {
							return features, fmt.Errorf("%s has unsupported MaxItems", strings.Join(path, "/"))
						}
					}

					e.printf(",\n")
					e.printf("}/*END NESTED OBJECT*/,\n")
				}
			default:
				return features, unsupportedTypeError(path, fmt.Sprintf("key-value map of %s", propertyType))
			}
			for _, pattern := range patterns[1:] {
				e.printf("// Pattern %q ignored.\n", pattern)
			}

			break
		}

		//
		// Object.
		//
		if len(property.Properties) == 0 {
			// Schemaless object => JSON string.
			features.UsesFrameworkJSONTypes = true

			e.printf("schema.StringAttribute{/*START ATTRIBUTE*/\n")
			e.printf("CustomType:jsontypes.NormalizedType{},\n")

			fwPlanModifierPackage = "stringplanmodifier"
			fwPlanModifierType = "String"
			fwValidatorType = "String"

			break
		}

		fwPlanModifierPackage = "objectplanmodifier"
		fwPlanModifierType = "Object"
		fwValidatorType = "Object"

		e.printf("schema.SingleNestedAttribute{/*START ATTRIBUTE*/\n")
		e.printf("Attributes:")
		f, err := e.emitSchema(
			tfType,
			attributeNameMap,
			parent{
				computedAndOptional: computedAndOptional,
				computedOnly:        computedOnly,
				path:                path,
				reqd:                property,
			},
			property.Properties)

		if err != nil {
			return features, err
		}

		features = features.LogicalOr(f)

		e.printf(",\n")

	default:
		return features, unsupportedTypeError(path, propertyType)
	}

	if description := property.Description; description != nil {
		e.printf("Description:%q,\n", *description)
	}

	// Return early as attribute validations are not required and additional configurations are not supported for data source.
	if e.IsDataSource {
		e.printf("Computed:true,\n")
		e.printf("}/*END ATTRIBUTE*/")

		return features, nil
	}

	if required {
		e.printf("Required:true,\n")
	}
	if optional {
		e.printf("Optional:true,\n")
	}
	if computed {
		e.printf("Computed:true,\n")
	}

	// Handle any default value.
	if f, defaultValue, planModifier, err := attributeDefaultValue(path, property); err != nil {
		return features, err
	} else {
		features = features.LogicalOr(f)
		if defaultValue != "" {
			e.printf("Default:%s,\n", defaultValue)
		}
		if planModifier != "" {
			planModifiers = append(planModifiers, planModifier)
		}
	}

	if setNotNullValidator {
		features.UsesInternalValidatorsPackage = true
		validators = append(validators, fmt.Sprintf("fwvalidators.NotNull%s()", fwValidatorType))
	}

	// Don't emit validators for Computed-only attributes.
	if !computedOnly {
		if len(validators) > 0 {
			features.HasValidator = true
			e.printf("Validators:[]validator.%s{/*START VALIDATORS*/\n", fwValidatorType)
			for _, validator := range validators {
				e.printf("%s,\n", validator)
			}
			e.printf("}/*END VALIDATORS*/,\n")
		}
	} else {
		features.FrameworkValidatorsPackages = nil
		features.UsesRegexpInValidation = false
	}

	if computed && !parentComputedOnly {
		// Computed.
		// If our parent is Computed-only (and hence we are) then we don't need our own plan modifier.
		planModifiers = append(planModifiers, fmt.Sprintf("%s.UseStateForUnknown()", fwPlanModifierPackage))
		features.FrameworkPlanModifierPackages = append(features.FrameworkPlanModifierPackages, fwPlanModifierPackage)
	}

	if createOnly {
		// ForceNew.
		if optional && computed {
			planModifiers = append(planModifiers, fmt.Sprintf("%s.RequiresReplaceIfConfigured()", fwPlanModifierPackage))
		} else {
			planModifiers = append(planModifiers, fmt.Sprintf("%s.RequiresReplace()", fwPlanModifierPackage))
		}
		features.FrameworkPlanModifierPackages = append(features.FrameworkPlanModifierPackages, fwPlanModifierPackage)
	}

	if len(planModifiers) > 0 {
		e.printf("PlanModifiers:[]planmodifier.%s{/*START PLAN MODIFIERS*/\n", fwPlanModifierType)
		for _, planModifier := range planModifiers {
			e.printf("%s,\n", planModifier)
		}
		e.printf("}/*END PLAN MODIFIERS*/,\n")
	}

	if writeOnly {
		e.printf("// %s is a write-only property.\n", name)
	}

	if !createOnly && !readOnly {
		features.HasUpdatableProperty = true
	}

	e.printf("}/*END ATTRIBUTE*/")

	return features, nil
}

// emitSchema emits a CloudFormation schema (a map of property names to
// Attributes). Property names are sorted first to reduce diffs.
func (e Emitter) emitSchema(tfType string, attributeNameMap map[string]string, parent parent, properties map[string]*cfschema.Property) (Features, error) {
	names := tfmaps.Keys(properties)
	sort.Strings(names)

	var features Features

	e.printf("map[string]schema.Attribute{/*START SCHEMA*/\n")
	for _, name := range names {
		tfAttributeName := naming.CloudFormationPropertyToTerraformAttribute(name)

		if e.PathAwareNames {
			// Path-aware mode stores "CfParentPath/tfAttr" -> CfPropertyName.
			// Paths are unique by construction, so no collision is possible;
			// still apply the same top-level id/provider renames as the flat
			// path so path-aware and flat resources behave identically at the
			// root.
			switch {
			case len(parent.path) == 0 && tfAttributeName == "id":
				const partCount = 3
				parts := strings.SplitN(tfType, "_", partCount)
				relativeTfType := parts[2]
				tfAttributeName = relativeTfType + "_id"
			case len(parent.path) == 0 && tfAttributeName == "provider":
				tfAttributeName = "provider_name"
			}
			if err := e.recordAttributeName(attributeNameMap, parent.path, tfAttributeName, name); err != nil {
				return features, err
			}
		} else {
			switch {
			case len(parent.path) == 0 && tfAttributeName == "id":
				// Terraform uses "id" as the attribute name for the resource's primary identifier.
				// If the resource has its own "Id" property, swap in a new Terraform attribute name.
				const (
					partCount = 3
				)
				parts := strings.SplitN(tfType, "_", partCount)
				// "awscc_wafv2_regex_pattern_set" -> "regex_pattern_set"
				relativeTfType := parts[2]
				tfAttributeName = relativeTfType + "_id"
				if _, ok := attributeNameMap[tfAttributeName]; ok {
					return features, fmt.Errorf("top-level property %s conflicts with id", tfAttributeName)
				}
				attributeNameMap[tfAttributeName] = name

			case len(parent.path) == 0 && tfAttributeName == "provider":
				// Map "provider" to "provider_name" to avoid conflicts with the meta-argument.
				tfAttributeName = "provider_name"
				if _, ok := attributeNameMap[tfAttributeName]; ok {
					return features, fmt.Errorf("top-level property %s conflicts with provider", tfAttributeName)
				}
				attributeNameMap[tfAttributeName] = name

			default:
				if err := e.recordAttributeName(attributeNameMap, parent.path, tfAttributeName, name); err != nil {
					return features, err
				}
			}
		}

		e.printf("// Property: %s\n", name)

		// Only dump top-level property schemas as nested properties have been expanded here.
		if len(parent.path) == 0 {
			e.printf("// CloudFormation resource type schema:\n")
			// Comment out each line.
			e.printf("%s\n", regexp.MustCompile(`(?m)^`).ReplaceAllString(fmt.Sprintf("%v", properties[name]), "// "))
		}

		var attributeBody strings.Builder
		attributeEmitter := e
		attributeEmitter.Writer = &attributeBody

		f, err := attributeEmitter.emitAttribute(
			tfType,
			attributeNameMap,
			append(parent.path, name),
			name,
			properties[name],
			parent.reqd.IsRequired(name),
			parent.computedOnly,
			parent.computedAndOptional,
		)

		if err != nil {
			return features, err
		}

		features = features.LogicalOr(f)

		if e.attributeFunctions != nil {
			// #3270 deduplicated emission: reference a shared helper function
			// that constructs this attribute. Used only for de-recursed
			// schemas (gated via Emitter.Deduplicate).
			functionName, err := e.attributeFunctions.register(attributeBody.String())
			if err != nil {
				return features, err
			}

			e.printf("%q:%s(),\n", tfAttributeName, functionName)
		} else {
			// Pre-#3270 inline emission.
			e.printf("%q:%s,\n", tfAttributeName, attributeBody.String())
		}
	}
	e.printf("}/*END SCHEMA*/")

	return features, nil
}

// printf emits a formatted string to the underlying writer.
func (e Emitter) printf(format string, a ...any) {
	fprintf(e.Writer, format, a...)
}

// warnf emits a formatted warning message to the UI.
func (e Emitter) warnf(format string, a ...any) {
	e.Ui.Warn(fmt.Sprintf(format, a...))
}

// fprintf writes a formatted string to a Writer.
func fprintf(w io.Writer, format string, a ...any) {
	_, _ = io.WriteString(w, fmt.Sprintf(format, a...))
}

type aggregate int

const (
	aggregateNone aggregate = iota
	aggregateList
	aggregateSet
	aggregateMultiset
	aggregateOrderedSet
)

// aggregate returns the type of a Property.
func aggregateType(property *cfschema.Property) aggregate {
	if property.Type.String() != cfschema.PropertyTypeArray {
		return aggregateNone
	}

	// https://github.com/aws-cloudformation/cloudformation-resource-schema#insertionorder
	insertionOrder := true
	if property.InsertionOrder != nil {
		insertionOrder = *property.InsertionOrder
	}
	uniqueItems := false
	if property.UniqueItems != nil {
		uniqueItems = *property.UniqueItems
	}

	if uniqueItems && !insertionOrder {
		return aggregateSet
	}

	if uniqueItems && insertionOrder {
		return aggregateOrderedSet
	}

	if !uniqueItems && !insertionOrder {
		return aggregateMultiset
	}

	return aggregateList
}

// recordAttributeName records the CloudFormation property name behind a
// Terraform attribute name. Path-aware mode keys the map by
// "CfParentPath/tfAttr"; flat mode keys it by the attribute name alone and
// rejects two different property names for the same attribute name.
func (e Emitter) recordAttributeName(attributeNameMap map[string]string, parentPath []string, tfAttributeName, cfPropertyName string) error {
	if e.PathAwareNames {
		attributeNameMap[strings.Join(append(slices.Clone(parentPath), tfAttributeName), "/")] = cfPropertyName
		return nil
	}

	if existing, ok := attributeNameMap[tfAttributeName]; ok {
		if existing != cfPropertyName {
			return fmt.Errorf("%s overwrites %s for Terraform attribute %s", cfPropertyName, existing, tfAttributeName)
		}
		return nil
	}
	attributeNameMap[tfAttributeName] = cfPropertyName

	return nil
}

// nestedListElementType returns the element type of the inner list of a list
// of lists: a primitive, or an object whose properties are all primitives. The
// inner list is emitted as a Terraform object type rather than nested
// attributes, as the Plugin Framework cannot nest a list directly in a list.
func (e Emitter) nestedListElementType(attributeNameMap map[string]string, path []string, items *cfschema.Property) (Features, string, error) {
	var features Features

	if t := primitiveElementType(items); t != "" {
		return features, t, nil
	}

	if items.Type.String() != cfschema.PropertyTypeObject || len(items.PatternProperties) > 0 || len(items.Properties) == 0 {
		return features, "", unsupportedTypeError(path, fmt.Sprintf("list of array of %s", items.Type.String()))
	}

	w := &strings.Builder{}
	fprintf(w, "types.ObjectType{AttrTypes:map[string]attr.Type{\n")
	names := tfmaps.Keys(items.Properties)
	sort.Strings(names)
	for _, name := range names {
		t := primitiveElementType(items.Properties[name])
		if t == "" {
			return features, "", unsupportedTypeError(path, fmt.Sprintf("list of array of object with %s property %s", items.Properties[name].Type.String(), name))
		}
		tfAttributeName := naming.CloudFormationPropertyToTerraformAttribute(name)
		if err := e.recordAttributeName(attributeNameMap, path, tfAttributeName, name); err != nil {
			return features, "", err
		}
		fprintf(w, "%q:%s,\n", tfAttributeName, t)
	}
	fprintf(w, "}}")
	features.UsesFrameworkAttr = true

	return features, w.String(), nil
}

// primitiveElementType returns the Plugin Framework type of a primitive
// property, or "" if the property is not a primitive.
func primitiveElementType(property *cfschema.Property) string {
	switch property.Type.String() {
	case cfschema.PropertyTypeBoolean:
		return "types.BoolType"
	case cfschema.PropertyTypeInteger:
		return "types.Int64Type"
	case cfschema.PropertyTypeNumber:
		return "types.Float64Type"
	case cfschema.PropertyTypeString:
		return "types.StringType"
	default:
		return ""
	}
}

func unsupportedTypeError(path []string, typ string) error {
	return fmt.Errorf("%s is of unsupported type: %s", strings.Join(path, "/"), typ)
}

// listLengthValidator returns any list length AttributeValidator for the specified Property.
func listLengthValidator(path []string, property *cfschema.Property) (string, error) { //nolint:unparam
	if property.MinItems != nil && property.MaxItems == nil {
		return fmt.Sprintf("listvalidator.SizeAtLeast(%d)", *property.MinItems), nil
	} else if property.MinItems == nil && property.MaxItems != nil {
		return fmt.Sprintf("listvalidator.SizeAtMost(%d)", *property.MaxItems), nil
	} else if property.MinItems != nil && property.MaxItems != nil {
		return fmt.Sprintf("listvalidator.SizeBetween(%d,%d)", *property.MinItems, *property.MaxItems), nil
	}

	return "", nil
}

func setLengthValidator(path []string, property *cfschema.Property) (string, error) { //nolint:unparam
	if property.MinItems != nil && property.MaxItems == nil {
		return fmt.Sprintf("setvalidator.SizeAtLeast(%d)", *property.MinItems), nil
	} else if property.MinItems == nil && property.MaxItems != nil {
		return fmt.Sprintf("setvalidator.SizeAtMost(%d)", *property.MaxItems), nil
	} else if property.MinItems != nil && property.MaxItems != nil {
		return fmt.Sprintf("setvalidator.SizeBetween(%d,%d)", *property.MinItems, *property.MaxItems), nil
	}

	return "", nil
}

// attributeDefaultValue returns any default value for the specified Property.
func attributeDefaultValue(path []string, property *cfschema.Property) (Features, string, string, error) {
	var features Features

	switch property.Default.(type) {
	case nil:
		return features, "", "", nil
	}

	switch propertyType := property.Type.String(); propertyType {
	//
	// Primitive types.
	//
	case cfschema.PropertyTypeBoolean:
		switch v := property.Default.(type) {
		case bool:
			features.FrameworkDefaultsPackages = append(features.FrameworkDefaultsPackages, "booldefault")
			return features, fmt.Sprintf("booldefault.StaticBool(%t)", v), "", nil
		case string:
			if v, err := strconv.ParseBool(v); err != nil {
				return features, "", "", err
			} else {
				features.FrameworkDefaultsPackages = append(features.FrameworkDefaultsPackages, "booldefault")
				return features, fmt.Sprintf("booldefault.StaticBool(%t)", v), "", nil
			}
		default:
			return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
		}

	case cfschema.PropertyTypeInteger:
		switch v := property.Default.(type) {
		case float64:
			features.FrameworkDefaultsPackages = append(features.FrameworkDefaultsPackages, "int64default")
			return features, fmt.Sprintf("int64default.StaticInt64(%d)", int64(v)), "", nil
		default:
			return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
		}

	case cfschema.PropertyTypeNumber:
		switch v := property.Default.(type) {
		case float64:
			features.FrameworkDefaultsPackages = append(features.FrameworkDefaultsPackages, "float64default")
			return features, fmt.Sprintf("float64default.StaticFloat64(%f)", v), "", nil
		default:
			return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
		}

	case cfschema.PropertyTypeString:
		switch v := property.Default.(type) {
		case bool:
			features.FrameworkDefaultsPackages = append(features.FrameworkDefaultsPackages, "stringdefault")
			return features, fmt.Sprintf("stringdefault.StaticString(%q)", strconv.FormatBool(v)), "", nil
		case string:
			features.FrameworkDefaultsPackages = append(features.FrameworkDefaultsPackages, "stringdefault")
			return features, fmt.Sprintf("stringdefault.StaticString(%q)", v), "", nil
		default:
			return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
		}

	//
	// Complex types.
	//
	case cfschema.PropertyTypeArray:
		if arrayType := aggregateType(property); arrayType == aggregateSet {
			//
			// Set.
			//
			switch v := property.Default.(type) {
			case []any:
				switch itemType := property.Items.Type.String(); itemType {
				case cfschema.PropertyTypeString:
					features.UsesInternalDefaultsPackage = true
					w := &strings.Builder{}
					fprintf(w, "defaults.StaticSetOfString(\n")
					for _, elem := range v {
						switch v := elem.(type) {
						case string:
							fprintf(w, "%q,\n", v)
						default:
							return features, "", "", fmt.Errorf("%s (%s/%s) has invalid default value element type: %T", strings.Join(path, "/"), propertyType, itemType, v)
						}
					}
					fprintf(w, ")")
					return features, w.String(), "", nil

				case cfschema.PropertyTypeObject:
					if len(v) == 0 {
						features.UsesInternalDefaultsPackage = true
						return features, "", "defaults.EmptySetNestedObject()", nil
					}
					return features, "", "", fmt.Errorf("%s (%s) has unsupported default value item type length (>0): %s", strings.Join(path, "/"), propertyType, itemType)

				default:
					return features, "", "", fmt.Errorf("%s (%s) has unsupported default value item type: %s", strings.Join(path, "/"), propertyType, itemType)
				}
			default:
				return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
			}
		} else {
			//
			// List.
			//
			switch v := property.Default.(type) {
			case []any:
				switch itemType := property.Items.Type.String(); itemType {
				case cfschema.PropertyTypeString:
					features.UsesInternalDefaultsPackage = true
					w := &strings.Builder{}
					fprintf(w, "defaults.StaticListOfString(\n")
					for _, elem := range v {
						switch v := elem.(type) {
						case string:
							fprintf(w, "%q,\n", v)
						default:
							return features, "", "", fmt.Errorf("%s (%s/%s) has invalid default value element type: %T", strings.Join(path, "/"), propertyType, itemType, v)
						}
					}
					fprintf(w, ")")
					return features, w.String(), "", nil

				case cfschema.PropertyTypeObject:
					if len(v) == 0 {
						features.UsesInternalDefaultsPackage = true
						return features, "", "defaults.EmptyListNestedObject()", nil
					}
					return features, "", "", fmt.Errorf("%s (%s) has unsupported default value item type length (>0): %s", strings.Join(path, "/"), propertyType, itemType)

				default:
					return features, "", "", fmt.Errorf("%s (%s) has unsupported default value item type: %s", strings.Join(path, "/"), propertyType, itemType)
				}
			default:
				return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
			}
		}

	case cfschema.PropertyTypeObject:
		switch v := property.Default.(type) {
		case map[string]any:
			if _, ok := v["properties"]; ok {
				// For example:
				//
				// "ReplicationSpecification": {
				// 	"type": "object",
				// 	"additionalProperties": false,
				// 	"properties": {
				// 	  "ReplicationStrategy": {
				// 		"type": "string",
				// 		"enum": [
				// 		  "SINGLE_REGION",
				// 		  "MULTI_REGION"
				// 		]
				// 	  },
				// 	  "RegionList": {
				// 		"$ref": "#/definitions/RegionList"
				// 	  }
				// 	},
				// 	"default": {
				// 	  "properties": {
				// 		"ReplicationStrategy": {
				// 		  "type": "string",
				// 		  "const": "SINGLE_REGION"
				// 		}
				// 	  }
				// 	},
				// 	"dependencies": {
				// 	  "RegionList": [
				// 		"ReplicationStrategy"
				// 	  ]
				// 	}
				// },
				//
				return features, "", "", nil
			}

			features.UsesInternalDefaultsPackage = true
			w := &strings.Builder{}
			w.WriteString("defaults.StaticPartialObject(")
			writeObjectGoLiteral(w, v)
			w.WriteString(")")
			return features, "", w.String(), nil
		default:
			return features, "", "", fmt.Errorf("%s (%s) has invalid default value type: %T", strings.Join(path, "/"), propertyType, v)
		}

	default:
		return features, "", "", fmt.Errorf("%s (%s) has unsupported default value type", strings.Join(path, "/"), propertyType)
	}
}

type primitiveValidatorsGenerator func([]string, *cfschema.Property) (Features, []string, error)

// integerValidators returns any validators for the specified integer Property.
func integerValidators(path []string, property *cfschema.Property) (Features, []string, error) {
	var features Features

	if propertyType := property.Type.String(); propertyType != cfschema.PropertyTypeInteger {
		return features, nil, fmt.Errorf("invalid property type: %s", propertyType)
	}

	var validators []string

	if property.Minimum != nil && property.Maximum == nil {
		min, err := (*property.Minimum).Int64()

		if err != nil {
			return features, nil, err
		}

		validators = append(validators, fmt.Sprintf("int64validator.AtLeast(%d)", min))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "int64validator")
	} else if property.Minimum == nil && property.Maximum != nil {
		max, err := (*property.Maximum).Int64()

		if err != nil {
			return features, nil, err
		}

		validators = append(validators, fmt.Sprintf("int64validator.AtMost(%d)", max))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "int64validator")
	} else if property.Minimum != nil && property.Maximum != nil {
		min, err := (*property.Minimum).Int64()

		if err != nil {
			return features, nil, err
		}

		max, err := (*property.Maximum).Int64()

		if err != nil {
			return features, nil, err
		}

		validators = append(validators, fmt.Sprintf("int64validator.Between(%d,%d)", min, max))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "int64validator")
	}

	if property.Format != nil {
		if format := *property.Format; format != "int64" {
			return features, nil, fmt.Errorf("%s has unsupported format: %s", strings.Join(path, "/"), format)
		}
	}

	if len(property.Enum) > 0 {
		w := &strings.Builder{}
		fprintf(w, "int64validator.OneOf(\n")
		for _, enum := range property.Enum {
			fprintf(w, "%d", int(enum.(float64)))
			fprintf(w, ",\n")
		}
		fprintf(w, ")")
		validators = append(validators, w.String())
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "int64validator")
	}

	return features, validators, nil
}

// numberValidators returns any validators for the specified number Property.
func numberValidators(path []string, property *cfschema.Property) (Features, []string, error) {
	var features Features

	if propertyType := property.Type.String(); propertyType != cfschema.PropertyTypeNumber {
		return features, nil, fmt.Errorf("invalid property type: %s", propertyType)
	}

	var validators []string

	if property.Minimum != nil && property.Maximum == nil {
		min, err := (*property.Minimum).Float64()

		if err != nil {
			return features, nil, err
		}

		validators = append(validators, fmt.Sprintf("float64validator.AtLeast(%f)", min))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "float64validator")
	} else if property.Minimum == nil && property.Maximum != nil {
		max, err := (*property.Maximum).Float64()

		if err != nil {
			return features, nil, err
		}

		validators = append(validators, fmt.Sprintf("float64validator.AtMost(%f)", max))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "float64validator")
	} else if property.Minimum != nil && property.Maximum != nil {
		min, err := (*property.Minimum).Float64()

		if err != nil {
			return features, nil, err
		}

		max, err := (*property.Maximum).Float64()

		if err != nil {
			return features, nil, err
		}

		validators = append(validators, fmt.Sprintf("float64validator.Between(%f,%f)", min, max))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "float64validator")
	}

	if property.Format != nil {
		if format := *property.Format; format != "double" {
			return features, nil, fmt.Errorf("%s has unsupported format: %s", strings.Join(path, "/"), format)
		}
	}

	if len(property.Enum) > 0 {
		return features, nil, fmt.Errorf("%s has enumerated values", strings.Join(path, "/"))
	}

	return features, validators, nil
}

// stringCustomType returns any custom type for the specified string Property.
func stringCustomType(path []string, property *cfschema.Property) (Features, string, error) { //nolint:unparam
	var features Features
	var customType string

	if propertyType := property.Type.String(); propertyType != cfschema.PropertyTypeString {
		return features, customType, fmt.Errorf("invalid property type: %s", propertyType)
	}

	if property.Format != nil {
		switch format := *property.Format; format {
		case "date-time":
			features.UsesFrameworkTimeTypes = true
			customType = "timetypes.RFC3339Type{}"
		}
	}

	return features, customType, nil
}

// stringValidators returns any validators for the specified string Property.
func stringValidators(path []string, property *cfschema.Property) (Features, []string, error) {
	var features Features

	if propertyType := property.Type.String(); propertyType != cfschema.PropertyTypeString {
		return features, nil, fmt.Errorf("invalid property type: %s", propertyType)
	}

	var validators []string

	if property.MinLength != nil && property.MaxLength == nil {
		validators = append(validators, fmt.Sprintf("stringvalidator.UTF8LengthAtLeast(%d)", *property.MinLength))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "stringvalidator")
	} else if property.MinLength == nil && property.MaxLength != nil {
		validators = append(validators, fmt.Sprintf("stringvalidator.UTF8LengthAtMost(%d)", *property.MaxLength))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "stringvalidator")
	} else if property.MinLength != nil && property.MaxLength != nil {
		validators = append(validators, fmt.Sprintf("stringvalidator.UTF8LengthBetween(%d,%d)", *property.MinLength, *property.MaxLength))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "stringvalidator")
	}

	if property.Pattern != nil && *property.Pattern != "" {
		features.UsesRegexpInValidation = true
		validators = append(validators, fmt.Sprintf("stringvalidator.RegexMatches(regexp.MustCompile(%q), \"\")", *property.Pattern))
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "stringvalidator")
	}

	if property.Format != nil {
		switch format := *property.Format; format {
		default:
			// TODO
			// return nil, fmt.Errorf("%s has unsupported format: %s", strings.Join(path, "/"), format)
		}
	}

	if len(property.Enum) > 0 {
		w := &strings.Builder{}
		fprintf(w, "stringvalidator.OneOf(\n")
		for _, enum := range property.Enum {
			fprintf(w, "\"")
			fprintf(w, "%s", enum.(string))
			fprintf(w, "\",\n")
		}
		fprintf(w, ")")
		validators = append(validators, w.String())
		features.FrameworkValidatorsPackages = append(features.FrameworkValidatorsPackages, "stringvalidator")
	}

	return features, validators, nil
}

func writeObjectGoLiteral(w io.Writer, obj map[string]any) {
	if obj == nil {
		fprintf(w, "nil")
		return
	}

	// Sort the keys to reduce diffs.
	keys := tfmaps.Keys(obj)
	sort.Strings(keys)

	fprintf(w, "map[string]any{\n")
	for _, key := range keys {
		fprintf(w, "%q:", naming.CloudFormationPropertyToTerraformAttribute(key))
		switch value := obj[key]; v := value.(type) {
		case bool:
			fprintf(w, "%t", v)
		case string:
			fprintf(w, "%q", v)
		case map[string]any:
			writeObjectGoLiteral(w, v)
		default:
			fprintf(w, "nil")
		}
		fprintf(w, ",\n")
	}
	fprintf(w, "}")
}
