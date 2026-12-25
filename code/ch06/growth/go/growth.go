package main

import "fmt"

// ANCHOR: chain
//go:noinline
func growth(factor []float32) float32 {
	total := float32(1)
	for _, x := range factor {
		total *= x
	}
	return total
}

// ANCHOR_END: chain

func main() {
	factors := []float32{1.5, 0.5, 3, 1.25}
	if growth(nil) != 1 || growth(factors) != 1.5*0.5*3*1.25 {
		panic("wrong product")
	}
	fmt.Println("ok")
}
