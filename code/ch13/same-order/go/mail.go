package main

import (
	"fmt"
	"os"
	"sync/atomic"
)

// ANCHOR: mail
//go:noinline
func put(price, ready *atomic.Int32, p int32) {
	price.Store(p)
	ready.Store(1)
}

//go:noinline
func look(price, ready *atomic.Int32) int32 {
	if ready.Load() == 0 {
		return -1
	}
	return price.Load()
}

// ANCHOR_END: mail

func main() {
	for i := int32(0); i < 10000; i++ {
		var price, ready atomic.Int32
		go put(&price, &ready, 500+i)
		got := look(&price, &ready)
		for got == -1 {
			got = look(&price, &ready)
		}
		if got != 500+i {
			fmt.Println("price", got, "in round", i)
			os.Exit(1)
		}
	}
	fmt.Println("ok")
}
