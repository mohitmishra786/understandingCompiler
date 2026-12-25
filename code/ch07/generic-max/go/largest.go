package main

import (
	"cmp"
	"fmt"
)

// ANCHOR: largest
//go:noinline
func largest[T cmp.Ordered](x []T) T {
	best := x[0]
	for _, v := range x {
		if v > best {
			best = v
		}
	}
	return best
}

type meters int
type seconds int

// ANCHOR_END: largest

func main() {
	if largest([]int{3, 9, 4}) != 9 || largest([]float64{0.5, -1}) != 0.5 ||
		largest([]meters{1, 7}) != 7 || largest([]seconds{8, 2}) != 8 ||
		largest([]string{"ab", "b", "a"}) != "b" {
		panic("wrong number")
	}
	fmt.Println("ok")
}
