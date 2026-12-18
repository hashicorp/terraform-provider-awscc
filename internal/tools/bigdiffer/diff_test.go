// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package main

import (
	"fmt"
	"strings"
)

// firstDiff reports the first differing line between want (the committed
// bytes) and got (what bigdiffer produced).
func firstDiff(want, got []byte) string {
	wl := strings.Split(string(want), "\n")
	gl := strings.Split(string(got), "\n")
	for i := 0; i < len(wl) && i < len(gl); i++ {
		if wl[i] != gl[i] {
			return fmt.Sprintf("  first diff at line %d:\n    want: %q\n    got:  %q", i+1, wl[i], gl[i])
		}
	}
	if len(wl) != len(gl) {
		return fmt.Sprintf("  line count differs: want=%d got=%d", len(wl), len(gl))
	}
	return "  (identical by lines; trailing bytes differ)"
}
