package main

import "fmt"

// ANCHOR: share
//go:noinline
func shareOut(things, people int64) (each, rest int64) {
	return things / people, things % people
}

// ANCHOR_END: share

func main() {
	for things := int64(-500); things <= 500; things++ {
		for people := int64(1); people <= 40; people++ {
			each, rest := shareOut(things, people)
			if each*people+rest != things || rest >= people || rest <= -people {
				panic(fmt.Sprint(things, people, each, rest))
			}
		}
	}
	fmt.Println("ok")
}
