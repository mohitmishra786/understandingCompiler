package main

import (
	"fmt"
	"math"
)

// ANCHOR: slot
//go:noinline
func slot(hash int32) int32 {
	h := hash
	if h < 0 {
		h = -h
	}
	if h < 0 { // true for one number
		h = 0
	}
	return h % 10
}

// ANCHOR_END: slot

func main() {
	if slot(-27) != 7 || slot(35) != 5 || slot(math.MinInt32) != 0 {
		panic("wrong slot")
	}
	fmt.Println("ok")
}
