package main

import "fmt"

var logged int32

// ANCHOR: fare
func discount(cents int32) int32 {
	return cents - cents/8
}

//go:noinline
func logFare(cents int32) int32 {
	logged = cents
	return cents
}

//go:noinline
func fare(zones int32) int32 {
	return logFare(discount(120 + 80*zones))
}

// ANCHOR_END: fare

func main() {
	for zones := int32(0); zones < 1000; zones++ {
		full := 120 + 80*zones
		if got := fare(zones); got != full-full/8 || logged != got {
			panic(fmt.Sprint(zones, got))
		}
	}
	fmt.Println("ok")
}
