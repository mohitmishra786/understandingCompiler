package main

import "fmt"

// ANCHOR: weeks
//go:noinline
func weeks(days uint32) uint32 {
	return days / 7
}

// ANCHOR_END: weeks

func main() {
	for q := uint32(0); q < 613566756; q += 9973 {
		if weeks(7*q) != q || weeks(7*q+6) != q {
			panic(fmt.Sprint(q))
		}
	}
	if weeks(4294967295) != 613566756 {
		panic("the largest number")
	}
	fmt.Println("ok")
}
