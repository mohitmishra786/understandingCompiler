package main

import (
	"fmt"
	"os"
	"sync"
	"sync/atomic"
)

// ANCHOR: ticket
var lastTicket atomic.Int32

//go:noinline
func nextTicket() int32 {
	return lastTicket.Add(1)
}

// ANCHOR_END: ticket

func main() {
	var seen [40001]atomic.Bool
	var wait sync.WaitGroup
	for t := 0; t < 4; t++ {
		wait.Add(1)
		go func() {
			defer wait.Done()
			for i := 0; i < 10000; i++ {
				if seen[nextTicket()].Swap(true) {
					fmt.Println("the same ticket twice")
					os.Exit(1)
				}
			}
		}()
	}
	wait.Wait()
	fmt.Println("ok")
}
