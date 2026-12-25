package main

import (
	"fmt"
	"math"
)

// ANCHOR: sign
//go:noinline
func belowZero(x float32) bool {
	return math.Float32bits(x)>>31 != 0
}

// ANCHOR_END: sign

func main() {
	minusZero := float32(math.Copysign(0, -1))
	if !belowZero(-2.5) || belowZero(0) || belowZero(7) || !belowZero(minusZero) {
		panic("wrong sign")
	}
	fmt.Println("ok")
}
