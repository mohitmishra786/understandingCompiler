package main

import "fmt"

// ANCHOR: points
type point struct{ x, y int }

//go:noinline
func manhattan(x, y int) int {
	p := &point{x, y}
	return max(p.x, -p.x) + max(p.y, -p.y)
}

//go:noinline
func mirrored(x, y int) *point {
	p := point{-x, -y}
	return &p
}

// ANCHOR_END: points

// ANCHOR: buffers
//go:noinline
func fixed(n int) int {
	buffer := make([]byte, 64)
	return len(buffer[:n])
}

//go:noinline
func large(n int) int {
	buffer := make([]byte, 100000)
	return len(buffer[:n])
}

// ANCHOR_END: buffers

func main() {
	if manhattan(-3, 4) != 7 || *mirrored(1, 2) != (point{-1, -2}) || fixed(9)+large(9) != 18 {
		panic("wrong number")
	}
	fmt.Println("ok")
}
