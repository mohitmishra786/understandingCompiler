package main

import "fmt"

// ANCHOR: add
//go:noinline
func add(a, b int32) int32 {
	return a + b
}

// ANCHOR_END: add

func main() {
	for a := int32(-300); a <= 300; a++ {
		for b := int32(-300); b <= 300; b++ {
			if got := add(a, b); got-b != a {
				panic(fmt.Sprintf("%d + %d gave %d", a, b, got))
			}
		}
	}
	fmt.Println("ok")
}
