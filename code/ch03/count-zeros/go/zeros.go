package main

import "fmt"

// ANCHOR: zeros
//go:noinline
func countZeros(values []int32) int {
	zeros := 0
	for _, v := range values {
		if v == 0 {
			zeros++
		}
	}
	return zeros
}

// ANCHOR_END: zeros

func main() {
	for n := 0; n < 300; n++ {
		values, want := make([]int32, n), 0
		for i := range values {
			values[i] = int32(i % 3)
			if i%3 == 0 {
				want++
			}
		}
		if got := countZeros(values); got != want {
			panic(fmt.Sprint(n, got, want))
		}
	}
	fmt.Println("ok")
}
