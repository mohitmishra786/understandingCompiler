package main

import "fmt"

// ANCHOR: gcd
func gcd(a, b uint32) uint32 {
	if b == 0 {
		return a
	}
	return gcd(b, a%b)
}

// ANCHOR_END: gcd

func main() {
	if gcd(48, 36) != 12 || gcd(17, 5) != 1 || gcd(0, 9) != 9 || gcd(1836311903, 1134903170) != 1 {
		panic("wrong divisor")
	}
	fmt.Println("ok")
}
