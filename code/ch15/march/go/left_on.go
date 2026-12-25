package main

import (
	"fmt"
	"math/bits"
)

//go:noinline
func leftOn(flags, off uint64) int {
	return bits.OnesCount64(flags &^ off)
}

func main() {
	if leftOn(0b1111, 0b0101) != 2 || leftOn(^uint64(0), 1) != 63 {
		panic("wrong count")
	}
	fmt.Println("ok")
}
