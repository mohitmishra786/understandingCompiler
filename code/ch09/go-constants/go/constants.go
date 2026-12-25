package main

import "fmt"

// ANCHOR: constants
const (
	grains = 1 << 64 // one grain of wheat more than a chessboard holds
	share  = grains / 8_000_000_000
	total  = 0.1 + 0.2
)

//go:noinline
func each() int { return share }

//go:noinline
func exact() bool { return total == 0.3 }

// ANCHOR_END: constants

// ANCHOR: start
var months = [...]int{31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
var yearDays = sum()

func sum() (days int) {
	for _, m := range months {
		days += m
	}
	return days
}

// ANCHOR_END: start

func main() {
	if each() != 2305843009 || !exact() || yearDays != 365 {
		panic("wrong constant")
	}
	fmt.Println("ok")
}
