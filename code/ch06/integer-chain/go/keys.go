package main

import "fmt"

// ANCHOR: mix
//go:noinline
func mix(x []uint32) uint32 {
	key := uint32(1)
	for _, v := range x {
		key *= v | 1
	}
	return key
}

// ANCHOR_END: mix

func main() {
	if mix(nil) != 1 || mix([]uint32{2, 5, 6, 1 << 31}) != 105+1<<31 {
		panic("wrong key")
	}
	fmt.Println("ok")
}
