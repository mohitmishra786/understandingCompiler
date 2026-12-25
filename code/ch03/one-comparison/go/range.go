package main

import "fmt"

// ANCHOR: range
//go:noinline
func isTeen(age int32) bool {
	return age >= 13 && age <= 19
}

// ANCHOR_END: range

// ANCHOR: ticket
//go:noinline
func ticket(age int32) int32 {
	if age >= 13 && age <= 19 {
		return 500
	}
	return 900
}

// ANCHOR_END: ticket

func main() {
	count := 0
	for age := int32(-1000); age < 1000; age++ {
		if isTeen(age) {
			count++
		}
		if isTeen(age) != (ticket(age) == 500) {
			panic(fmt.Sprint(age))
		}
	}
	if count != 7 || !isTeen(13) || !isTeen(19) {
		panic(fmt.Sprint(count))
	}
	fmt.Println("ok")
}
