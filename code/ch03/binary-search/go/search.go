package main

import "fmt"

// ANCHOR: find
//go:noinline
func find(a []int32, key int32) int {
	low, high := 0, len(a)
	for low < high {
		middle := int(uint(low+high) / 2)
		switch {
		case a[middle] == key:
			return middle
		case a[middle] < key:
			low = middle + 1
		default:
			high = middle
		}
	}
	return -1
}

// ANCHOR_END: find

func main() {
	for n := 0; n < 70; n++ {
		a := make([]int32, n)
		for i := range a {
			a[i] = int32(3 * i)
		}
		for key := int32(-2); key < int32(3*n+3); key++ {
			want := -1
			if key >= 0 && key%3 == 0 && int(key/3) < n {
				want = int(key / 3)
			}
			if got := find(a, key); got != want {
				panic(fmt.Sprint(n, key, got, want))
			}
		}
	}
	fmt.Println("ok")
}
