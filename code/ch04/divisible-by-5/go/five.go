package main

import "fmt"

// ANCHOR: five
//go:noinline
func fitsFive(x uint32) bool {
	return x%5 == 0
}

// ANCHOR_END: five

func main() {
	rest := 0
	for x := uint32(4294967295); x > 4290000000; x-- {
		if fitsFive(x) != (rest == 0) {
			panic(fmt.Sprint(x))
		}
		rest = (rest + 4) % 5
	}
	fmt.Println("ok")
}
