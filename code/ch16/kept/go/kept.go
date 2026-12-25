package main

import "fmt"

func digits(n uint32) int {
	count := 1
	for ; n > 9; n /= 10 {
		count++
	}
	return count
}

// ANCHOR: hidden
// Everybody can see these two, so they have to be read and written.
var number uint32 = 271828
var sink int

//go:noinline
func hidden(rounds int) {
	for i := 0; i < rounds; i++ {
		sink = digits(number)
	}
}

// ANCHOR_END: hidden

func main() {
	hidden(3)
	if sink != 6 || digits(9) != 1 || digits(10) != 2 {
		panic("wrong count")
	}
	fmt.Println("ok")
}
