// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package generic

import (
	"encoding/json"
	"fmt"
	"maps"
	"reflect"
	"slices"
	"sort"
	"strconv"
	"strings"

	"github.com/mattbaird/jsonpatch"
)

// patchDocument returns a JSON Patch document describing the difference between `old` and `new`.
// It sorts remove operations to ensure they are applied in reverse order to avoid index out of bounds errors.
// For order-unstable arrays (Tags, LoadBalancerAttributes, Set-typed attributes such as Config, etc.),
// it uses full-array replacement instead of index-based patches to avoid corruption when CloudFormation
// returns arrays in a different order than they were submitted. unorderedArrayPaths carries the
// CloudFormation paths of attributes known -- from the Terraform schema -- to be backed by a Set,
// and may be nil.
func patchDocument(old, new string, unorderedArrayPaths map[string]bool) (string, error) {
	patch, err := jsonpatch.CreatePatch([]byte(old), []byte(new))
	if err != nil {
		return "", err
	}

	patch = replaceKeyValueArrayPatchesWithFullReplace(patch, new, unorderedArrayPaths)

	// Sort the patch operations to ensure remove operations are applied in reverse order
	sortedPatch := sortPatchOperations(patch)

	// Resolve mutually exclusive property pairs last: the removals address the document
	// the patch produces (`new`), so they must be applied after every other operation.
	sortedPatch = resolveMutuallyExclusiveProperties(sortedPatch, old, new)

	// Ensure we always have a valid JSON array, even if empty
	if len(sortedPatch) == 0 {
		return "[]", nil
	}

	b, err := json.Marshal(sortedPatch)
	if err != nil {
		return "", err
	}

	// Verify that the marshaled JSON starts with '[' to ensure it's a valid JSON array
	result := string(b)
	if !strings.HasPrefix(result, "[") {
		return "[]", fmt.Errorf("generated patch document is not a valid JSON array: %s", result)
	}

	return result, nil
}

// mutuallyExclusivePropertyPairs lists property pairs that Cloud Control API returns
// together in a resource model but that the underlying service rejects when both are
// present in an update ("You must only specify exactly one of ..."). The first member
// of each pair is the derived/decoded form and is the one dropped when both are present.
var mutuallyExclusivePropertyPairs = [][2]string{
	{"SearchString", "SearchStringBase64"}, // AWS::WAFv2::WebACL / RuleGroup ByteMatchStatement
}

// resolveMutuallyExclusiveProperties appends remove operations for known mutually
// exclusive property pairs when the resource model the patch produces (newState) contains
// both members of a pair in the same object. Cloud Control API's GetResource can return
// both (e.g. a WAFv2 ByteMatchStatement created with SearchStringBase64 is returned with
// SearchString too), they then round-trip through state into the planned model, and the
// service fails ANY update whose resulting model still carries both — even an update that
// doesn't touch them.
//
// The derived member is removed, unless only the derived member's value differs from the
// value at the same location in oldState (the configuration changed it), in which case the
// other member is removed. If both differ, the pair is left for the service to report.
// Values are compared, not patch paths, so a change is seen even when an earlier step
// replaced an enclosing array as a whole.
//
// The removals address paths in newState, not in oldState: when the patch removes or
// reorders array elements (e.g. deleting the first of two rules), an object changes its
// index. The returned operations must therefore be applied after all others, so callers
// append them to an already sorted patch.
func resolveMutuallyExclusiveProperties(patch []jsonpatch.JsonPatchOperation, oldState, newState string) []jsonpatch.JsonPatchOperation {
	var oldDoc, newDoc map[string]any
	if err := json.Unmarshal([]byte(newState), &newDoc); err != nil {
		return patch
	}
	if err := json.Unmarshal([]byte(oldState), &oldDoc); err != nil {
		oldDoc = nil
	}

	// walk visits newNode and, alongside it, the node at the same location in oldState
	// (nil when there is none).
	var walk func(newNode, oldNode any, path string)
	walk = func(newNode, oldNode any, path string) {
		switch v := newNode.(type) {
		case map[string]any:
			o, _ := oldNode.(map[string]any)
			for _, pair := range mutuallyExclusivePropertyPairs {
				derived, canonical := pair[0], pair[1]
				if v[derived] == nil || v[canonical] == nil {
					continue
				}
				derivedChanged := !reflect.DeepEqual(v[derived], o[derived])
				canonicalChanged := !reflect.DeepEqual(v[canonical], o[canonical])
				switch {
				case derivedChanged && canonicalChanged:
					// Both changed; leave the conflict to the service.
				case derivedChanged:
					patch = append(patch, jsonpatch.NewPatch("remove", path+"/"+escapeJSONPointerToken(canonical), nil))
				default:
					patch = append(patch, jsonpatch.NewPatch("remove", path+"/"+escapeJSONPointerToken(derived), nil))
				}
			}
			// Visit keys in a fixed order so the appended operations are deterministic.
			for _, key := range slices.Sorted(maps.Keys(v)) {
				walk(v[key], o[key], path+"/"+escapeJSONPointerToken(key))
			}
		case []any:
			o, _ := oldNode.([]any)
			for idx, val := range v {
				var oldVal any
				if idx < len(o) {
					oldVal = o[idx]
				}
				walk(val, oldVal, path+"/"+strconv.Itoa(idx))
			}
		}
	}
	walk(newDoc, oldDoc, "")

	return patch
}

// escapeJSONPointerToken escapes a single JSON Pointer reference token (RFC 6901).
func escapeJSONPointerToken(s string) string {
	s = strings.ReplaceAll(s, "~", "~0")
	return strings.ReplaceAll(s, "/", "~1")
}

// replaceKeyValueArrayPatchesWithFullReplace replaces index-based patch operations targeting
// order-unstable arrays with full array replacements. CloudFormation does not preserve array
// ordering for key-value structures (objects with a "Key"/"key" field) or for any attribute
// whose CFN schema declares "insertionOrder": false (surfaced here via unorderedArrayPaths, the
// Set-typed attribute paths from the Terraform schema), so positional patches against either can
// target the wrong elements.
func replaceKeyValueArrayPatchesWithFullReplace(patch []jsonpatch.JsonPatchOperation, newState string, unorderedArrayPaths map[string]bool) []jsonpatch.JsonPatchOperation {
	var newDoc map[string]any
	if err := json.Unmarshal([]byte(newState), &newDoc); err != nil {
		return patch
	}

	// Find every array boundary (at any nesting depth) touched by an index-based
	// operation. A single deeply-nested op path can cross more than one array -- e.g.
	// an ordinary ordered list of objects where one object holds a Tags array -- so
	// every enclosing array is a candidate, not just the outermost or innermost one.
	arrayPaths := make(map[string]bool)
	for _, op := range patch {
		for _, arrayPath := range extractArrayPaths(op.Path) {
			arrayPaths[arrayPath] = true
		}
	}

	// Check which of those arrays need full-replace treatment (need to check old state
	// for removals). Each candidate is judged independently: an outer ordered list that
	// merely contains an order-unstable array is left alone, while the inner array (or a
	// top-level one) is flagged on its own merits.
	keyValueArrays := make(map[string]bool)
	for path := range arrayPaths {
		// Full-replace if it's a key-value shaped array, a known Set-typed (order-unstable)
		// attribute, or if all ops are removes (array deleted).
		if isKeyValueArray(newDoc, path) || unorderedArrayPaths[stripArrayIndices(path)] {
			keyValueArrays[path] = true
		} else if allOpsAreRemoves(patch, path) {
			// For removed arrays, assume they need full replace if being removed
			keyValueArrays[path] = true
		}
	}

	if len(keyValueArrays) == 0 {
		return patch
	}

	// Filter out index-based operations that fall within any flagged array, at any depth.
	var filtered []jsonpatch.JsonPatchOperation
	for _, op := range patch {
		covered := false
		for _, arrayPath := range extractArrayPaths(op.Path) {
			if keyValueArrays[arrayPath] {
				covered = true
				break
			}
		}
		if covered {
			continue
		}
		filtered = append(filtered, op)
	}

	// Add full replacements for key-value arrays (sorted for deterministic order)
	paths := make([]string, 0, len(keyValueArrays))
	for path := range keyValueArrays {
		paths = append(paths, path)
	}
	sort.Strings(paths)

	for _, path := range paths {
		if val := getValueAtPath(newDoc, path); val != nil {
			filtered = append(filtered, jsonpatch.NewPatch("replace", path, val))
		} else {
			filtered = append(filtered, jsonpatch.NewPatch("remove", path, nil))
		}
	}

	return filtered
}

// allOpsAreRemoves checks whether an array is being emptied out: every operation is
// either a remove of the array itself, or a remove of one of its direct elements
// (arrayPath + "/" + index, with nothing deeper). An op nested further down -- e.g.
// removing one field, or one element of a different array nested inside one of this
// array's elements -- does not count, so removing a single Tag from one element of an
// unrelated outer list doesn't cause the outer list to be spuriously flagged as removed.
func allOpsAreRemoves(patch []jsonpatch.JsonPatchOperation, arrayPath string) bool {
	hasOps := false
	for _, op := range patch {
		rest, ok := strings.CutPrefix(op.Path, arrayPath+"/")
		isDirectElement := ok && !strings.Contains(rest, "/")
		if !isDirectElement && op.Path != arrayPath {
			continue
		}
		hasOps = true
		if op.Operation != "remove" {
			return false
		}
	}
	return hasOps
}

// extractArrayPaths extracts the path of every array an index-based patch operation
// falls within, one per array index found in the path at any depth -- e.g. "/Tags/0"
// -> ["/Tags"], "/Config/0/StartTime/Hours" -> ["/Config"] for a patch that replaces a
// single field nested inside an array element, and "/A/0/Tags/1" -> ["/A", "/A/0/Tags"]
// for a Tags array nested inside another array's elements. The caller judges each
// candidate independently, since the array that actually needs full-replace treatment
// may be the outer one, the inner one, or (for a plain ordered list) neither.
func extractArrayPaths(path string) []string {
	parts := strings.Split(strings.TrimPrefix(path, "/"), "/")
	var paths []string
	for i, part := range parts {
		if _, err := strconv.Atoi(part); err == nil {
			paths = append(paths, "/"+strings.Join(parts[:i], "/"))
		}
	}
	return paths
}

// stripArrayIndices removes numeric path segments (array indices) from a JSON pointer
// path, e.g. "/QueueConfigs/0/Tags" -> "/QueueConfigs/Tags". Used to match a concrete,
// index-bearing array path from a runtime patch against the index-free skeleton paths
// precomputed from the Terraform schema (unorderedArrayPaths), since a Set nested inside
// another array's elements has no index placeholder in its schema-derived path.
func stripArrayIndices(path string) string {
	parts := strings.Split(path, "/")
	kept := make([]string, 0, len(parts))
	for _, p := range parts {
		if p == "" {
			continue
		}
		if _, err := strconv.Atoi(p); err == nil {
			continue
		}
		kept = append(kept, p)
	}
	return "/" + strings.Join(kept, "/")
}

// isKeyValueArray checks if the array at the given path contains key-value objects
func isKeyValueArray(doc map[string]any, path string) bool {
	val := getValueAtPath(doc, path)
	arr, ok := val.([]any)
	if !ok || len(arr) == 0 {
		return false
	}
	// Check if first element is a map with "Key" or "key" field
	m, ok := arr[0].(map[string]any)
	if !ok {
		return false
	}
	_, hasKey := m["Key"]
	_, haskey := m["key"]
	return hasKey || haskey
}

// getValueAtPath retrieves the value at a JSON pointer path
func getValueAtPath(doc map[string]any, path string) any {
	if path == "" || path == "/" {
		return doc
	}
	parts := strings.Split(strings.TrimPrefix(path, "/"), "/")
	var current any = doc
	for _, part := range parts {
		switch v := current.(type) {
		case map[string]any:
			current = v[part]
		case []any:
			if idx, err := strconv.Atoi(part); err == nil && idx >= 0 && idx < len(v) {
				current = v[idx]
			} else {
				return nil
			}
		default:
			return nil
		}
	}
	return current
}

// sortPatchOperations sorts the patch operations to ensure that remove operations
// are applied in reverse order (highest index first) to avoid index out of bounds errors.
func sortPatchOperations(patch []jsonpatch.JsonPatchOperation) []jsonpatch.JsonPatchOperation {
	// First, separate remove operations from other operations
	var removeOps []jsonpatch.JsonPatchOperation
	var otherOps []jsonpatch.JsonPatchOperation

	for _, op := range patch {
		if op.Operation == "remove" {
			removeOps = append(removeOps, op)
		} else {
			otherOps = append(otherOps, op)
		}
	}

	// Sort remove operations by path in reverse order, handling numeric indices correctly
	sort.Slice(removeOps, func(i, j int) bool {
		return comparePathsNumerically(removeOps[i].Path, removeOps[j].Path)
	})

	// Combine the operations back together with remove operations first
	return append(removeOps, otherOps...)
}

// comparePathsNumerically compares two JSON patch paths, treating array indices as numbers
//
// Returns true if path1 should come before path2 (higher indices first for removal).
func comparePathsNumerically(path1, path2 string) bool {
	parts1 := strings.Split(path1, "/")
	parts2 := strings.Split(path2, "/")

	for i := 0; i < len(parts1) && i < len(parts2); i++ {
		if idx1, err1 := strconv.Atoi(parts1[i]); err1 == nil {
			if idx2, err2 := strconv.Atoi(parts2[i]); err2 == nil {
				if idx1 != idx2 {
					return idx1 > idx2
				}
				continue
			}
		}
		if parts1[i] != parts2[i] {
			return parts1[i] > parts2[i]
		}
	}
	return len(parts1) > len(parts2)
}
