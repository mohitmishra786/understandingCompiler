// How many primes are below n?
package main

import (
	"fmt"
	"os"
	"strconv"
)

func primes(n int) int {
	hit := make([]bool, n)
	count := 0
	for i := 2; i < n; i++ {
		if hit[i] {
			continue
		}
		count++
		for k := i * i; k < n; k += i {
			hit[k] = true
		}
	}
	return count
}

func main() {
	n := 100
	if len(os.Args) > 1 {
		n, _ = strconv.Atoi(os.Args[1])
	}
	fmt.Println(primes(n))
}
