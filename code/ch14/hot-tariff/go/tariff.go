// The price of a day of parcels. With an argument, write a profile there.
package main

import (
	"fmt"
	"os"
	"runtime/pprof"
	"time"
)

// ANCHOR: types
type tariff interface{ price(grams int32) int32 }

type letter struct{ base, zone int32 }
type parcel struct{ base int32 }

func (l letter) price(grams int32) int32 {
	light := min(grams/20, 2)*40 + min(grams/50, 4)*30
	heavy := max(grams-250, 0)/25*20 + max(grams-1000, 0)/10
	far := l.zone*l.zone*5 + l.zone*min(grams/100, 10)
	sum := l.base + light + heavy + far
	return sum + max(sum%5, 1)*2
}

func (p parcel) price(grams int32) int32 { return p.base + grams/10 }

//go:noinline
func total(t tariff, weight []int32) int32 {
	sum := int32(0)
	for _, w := range weight {
		sum += t.price(w)
	}
	return sum
}

// ANCHOR_END: types

func day(kind []tariff, weight []int32, rounds int) (int32, time.Duration) {
	start := time.Now()
	sum := int32(0)
	for i := 0; i < rounds; i++ {
		sum += total(kind[i%len(kind)], weight)
	}
	return sum, time.Since(start)
}

func main() {
	if len(os.Args) > 1 {
		f, _ := os.Create(os.Args[1])
		pprof.StartCPUProfile(f)
		defer pprof.StopCPUProfile()
	}
	kind := make([]tariff, 100)
	for i := range kind {
		kind[i] = letter{110, 2}
	}
	kind[99] = parcel{400}
	weight := make([]int32, 4096)
	for i := range weight {
		weight[i] = int32(i * 7919 % 1200)
	}
	sum, best := day(kind, weight, 1000)
	for r := 0; r < 200; r++ {
		_, t := day(kind, weight, 1000)
		best = min(best, t)
	}
	fmt.Printf("%d, best %.2f ns for one price\n", sum, float64(best.Nanoseconds())/1000/4096)
}
