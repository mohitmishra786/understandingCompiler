package main

import (
	"fmt"
	"math"
)

// ANCHOR: sum
//go:noinline
func sum(x []int32) (s int32) {
	for _, v := range x {
		s += v
	}
	return s
}

// ANCHOR_END: sum

func main() {
	if sum([]int32{1, 2, 3}) != 6 || sum([]int32{math.MaxInt32, 1}) != math.MinInt32 {
		panic("wrong sum")
	}
	fmt.Println("ok")
}
