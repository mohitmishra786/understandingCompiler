package main

import "fmt"

// ANCHOR: table
var primes = makeTable()

func makeTable() (prime [256]bool) {
	for n := 2; n < 256; n++ {
		prime[n] = true
		for d := 2; d*d <= n; d++ {
			if n%d == 0 {
				prime[n] = false
			}
		}
	}
	return prime
}

//go:noinline
func isPrime(n uint8) bool { return primes[n] }

// ANCHOR_END: table

func main() {
	count := 0
	for n := 0; n < 256; n++ {
		if isPrime(uint8(n)) {
			count++
		}
	}
	if count != 54 {
		panic(count)
	}
	fmt.Println("ok")
}
