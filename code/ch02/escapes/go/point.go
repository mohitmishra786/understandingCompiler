package main

import "fmt"

// ANCHOR: points
type point struct{ x, y int }

//go:noinline
func lengthSquared(x, y int) int {
	p := &point{x, y}
	return p.x*p.x + p.y*p.y
}

//go:noinline
func newPoint(x, y int) *point {
	p := &point{x, y}
	return p
}

// ANCHOR_END: points

func main() {
	for x := -100; x <= 100; x++ {
		for y := -100; y <= 100; y++ {
			p := newPoint(x, y)
			if p.x != x || p.y != y || lengthSquared(x, y) != x*x+y*y {
				panic(fmt.Sprint(x, y))
			}
		}
	}
	fmt.Println("ok")
}
