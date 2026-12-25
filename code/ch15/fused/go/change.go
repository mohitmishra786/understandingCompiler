package main

import "fmt"

//go:noinline
func change(pieces, price, paid float64) float64 {
	return paid - pieces*price
}

func main() {
	if change(3, 1.5, 5) != 0.5 {
		panic("wrong change")
	}
	fmt.Println("ok")
}
