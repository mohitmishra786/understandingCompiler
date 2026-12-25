package main

import "fmt"

// ANCHOR: fade
//go:noinline
func fade(p []uint32, x uint32) {
	for i := range p {
		p[i] *= x*x + 2*x + 1
	}
}

// ANCHOR_END: fade

func main() {
	p := []uint32{1, 2, 1 << 31}
	fade(p, 2)
	if p[0] != 9 || p[1] != 18 || p[2] != 1<<31 {
		panic("wrong")
	}
	fmt.Println("ok")
}
