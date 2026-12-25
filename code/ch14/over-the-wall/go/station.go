package main

import (
	"fmt"
	"station/sensor"
)

// ANCHOR: warmest
func warmest(raw []int32) int32 {
	best := int32(-64)
	for _, r := range raw {
		best = max(best, sensor.Celsius(r))
	}
	return best
}

// ANCHOR_END: warmest

func main() {
	fmt.Println(warmest([]int32{512, 700, 688, 530}))
}
