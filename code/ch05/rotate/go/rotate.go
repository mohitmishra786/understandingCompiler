package main

import (
	"fmt"
	"math/bits"
)

// ANCHOR: rotate
//go:noinline
func rotate(x uint32, places int) uint32 {
	return bits.RotateLeft32(x, places)
}

// ANCHOR_END: rotate

func main() {
	x := uint32(0x80000001)
	for places := 0; places < 64; places++ {
		want := x
		for i := 0; i < places; i++ {
			want = want*2 + want>>31
		}
		if rotate(x, places) != want {
			panic(fmt.Sprint(places))
		}
	}
	fmt.Println("ok")
}
