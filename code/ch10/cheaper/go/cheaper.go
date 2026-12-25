package main

import "fmt"

// ANCHOR: cheaper
//go:noinline
func cheaper(a, b int32) int32 {
	if a < b {
		return a
	}
	return b
}

//go:noinline
func cheaperMin(a, b int32) int32 { return min(a, b) }

// ANCHOR_END: cheaper

func main() {
	for a := int32(-3); a < 4; a++ {
		for b := int32(-3); b < 4; b++ {
			if m := cheaper(a, b); m > a || m > b || m != a && m != b || m != cheaperMin(a, b) {
				panic("wrong price")
			}
		}
	}
	fmt.Println("ok")
}
