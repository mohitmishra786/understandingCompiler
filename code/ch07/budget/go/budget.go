package main

import "fmt"

func stir(h, x uint32) uint32 {
	h ^= x * 0x9E3779B1
	h = (h<<13|h>>19)*5 + 0xE6546B64
	h ^= h >> 16
	h *= 0x85EBCA6B
	return h ^ h>>13
}

// ANCHOR: point
func pointKey(x, y, z uint32) uint32 {
	return stir(stir(stir(1, x), y), z)
}

//go:noinline
func lineKey(from, to [3]uint32) uint32 {
	return pointKey(from[0], from[1], from[2]) ^
		pointKey(to[0], to[1], to[2])>>1
}

// ANCHOR_END: point

func main() {
	seen := map[uint32]bool{}
	for a := uint32(0); a < 100; a++ {
		for b := uint32(0); b < 100; b++ {
			seen[lineKey([3]uint32{a, 0, b}, [3]uint32{b, a, 7})] = true
		}
	}
	if len(seen) < 9990 {
		panic("too many equal keys")
	}
	fmt.Println("ok")
}
