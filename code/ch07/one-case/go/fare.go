package main

import "fmt"

// ANCHOR: fare
type vehicle int

const (
	bus vehicle = iota
	train
	taxi
)

func fare(v vehicle, km int32) int32 {
	switch v {
	case bus:
		return 3
	case train:
		return 2 + km/10
	}
	return 4 + 2*km
}

//go:noinline
func taxiFare(km int32) int32 {
	return fare(taxi, km)
}

// ANCHOR_END: fare

func main() {
	for km := int32(-100); km < 100; km++ {
		if taxiFare(km) != 4+km+km || fare(bus, km) != 3 || fare(train, 25) != 4 {
			panic(km)
		}
	}
	fmt.Println("ok")
}
