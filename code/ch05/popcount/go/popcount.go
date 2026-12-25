package main

import (
	"fmt"
	"math/bits"
)

// ANCHOR: ones
//go:noinline
func ones(x uint32) int {
	return bits.OnesCount32(x)
}

// ANCHOR_END: ones

func main() {
	x := uint32(1)
	for i := 0; i < 1000000; i++ {
		x = x*1664525 + 1013904223
		want := 0
		for rest := x; rest != 0; rest >>= 1 {
			want += int(rest & 1)
		}
		if ones(x) != want {
			panic(fmt.Sprint(x))
		}
	}
	fmt.Println("ok")
}
