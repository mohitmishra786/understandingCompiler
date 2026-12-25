package main

import (
	"fmt"
	"math/bits"
)

// ANCHOR: next
//go:noinline
func nextPower(x uint32) uint32 {
	return 1 << bits.Len32(x-1)
}

// ANCHOR_END: next

func main() {
	power := uint32(1)
	for x := uint32(1); x < 1<<24; x++ {
		if x > power {
			power *= 2
		}
		if nextPower(x) != power {
			panic(fmt.Sprint(x))
		}
	}
	if nextPower(1<<31) != 1<<31 {
		panic("the largest power")
	}
	fmt.Println("ok")
}
