package main

import "fmt"

// ANCHOR: times
//go:noinline
func times45(x int32) int32 {
	return x * 45
}

// ANCHOR_END: times

func main() {
	for i := int64(-3000000000); i < 3000000000; i += 4999999 {
		if x := int32(i); times45(x) != int32(int64(x)*45) {
			panic(fmt.Sprint(x))
		}
	}
	fmt.Println("ok")
}
