package main

import "fmt"

// ANCHOR: dot
//go:noinline
func dot(a, b []float32) float32 {
	var sum float32
	for i, x := range a {
		sum += x * b[i]
	}
	return sum
}

// ANCHOR_END: dot

func main() {
	for n := 0; n < 200; n++ {
		a, b := make([]float32, n), make([]float32, n)
		want := 0
		for i := range a {
			a[i], b[i] = float32(i%17), float32(i%5-2)
			want += (i % 17) * (i%5 - 2)
		}
		// Small whole numbers, so nothing is rounded.
		if got := dot(a, b); got != float32(want) {
			panic(fmt.Sprint(n, got, want))
		}
	}
	fmt.Println("ok")
}
