package main

import "fmt"

type tariff interface{ price(cents int) int }
type plain struct{}
type reduced struct{}

func (plain) price(cents int) int   { return cents + cents/4 }
func (reduced) price(cents int) int { return cents / 2 }

// The same guard. Go asks for the type behind the interface.
//
//go:noinline
func priceGuarded(t tariff, cents int) int {
	if p, ok := t.(plain); ok {
		return p.price(cents)
	}
	return t.price(cents)
}

func main() {
	for cents := -1000; cents < 1000; cents++ {
		if priceGuarded(plain{}, cents) != cents+cents/4 || priceGuarded(reduced{}, cents) != cents/2 {
			panic(cents)
		}
	}
	fmt.Println("ok")
}
