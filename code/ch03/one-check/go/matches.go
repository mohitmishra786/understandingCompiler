package main

import "fmt"

// ANCHOR: each
//go:noinline
func matches(a, b []int32) int {
	same := 0
	for i := range a {
		if a[i] == b[i] {
			same++
		}
	}
	return same
}

// ANCHOR_END: each

// ANCHOR: once
//go:noinline
func matchesOnce(a, b []int32) int {
	b = b[:len(a)]
	same := 0
	for i := range a {
		if a[i] == b[i] {
			same++
		}
	}
	return same
}

// ANCHOR_END: once

func stops(count func(a, b []int32) int, a, b []int32) (stopped bool) {
	defer func() { stopped = recover() != nil }()
	count(a, b)
	return
}

func main() {
	for n := 0; n < 200; n++ {
		a, b, want := make([]int32, n), make([]int32, n), 0
		for i := range a {
			a[i], b[i] = int32(i%3), int32(i%5)
			if i%3 == i%5 {
				want++
			}
		}
		if matches(a, b) != want || matchesOnce(a, b) != want {
			panic(fmt.Sprint(n, want))
		}
		if n > 0 && !(stops(matches, a, b[:n-1:n-1]) && stops(matchesOnce, a, b[:n-1:n-1])) {
			panic("a short slice has to stop the program")
		}
	}
	// The difference: b has room behind its end, and slicing may use it.
	a, b := []int32{1, 2, 3}, []int32{1, 2, 3}
	if !stops(matches, a, b[:2]) || matchesOnce(a, b[:2]) != 3 {
		panic("the room behind a slice")
	}
	fmt.Println("ok")
}
