package main

import "fmt"

// ANCHOR: count
//go:noinline
func commas(text []byte) (found int) {
	for _, c := range text {
		if c == ',' {
			found++
		}
	}
	return found
}

// ANCHOR_END: count

func main() {
	if n := commas([]byte("a,b,,c")); n != 3 {
		panic(n)
	}
	fmt.Println("ok")
}
