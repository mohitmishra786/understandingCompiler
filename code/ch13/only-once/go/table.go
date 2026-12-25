package main

import (
	"fmt"
	"os"
	"sync"
	"sync/atomic"
)

var built atomic.Int32

func build() *[100]int {
	built.Add(1)
	t := new([100]int)
	for i := range t {
		t[i] = i * i
	}
	return t
}

// ANCHOR: once
var getTable = sync.OnceValue(build)

func square(i int) int {
	return getTable()[i]
}

// ANCHOR_END: once

func main() {
	var wait sync.WaitGroup
	for t := 0; t < 8; t++ {
		wait.Add(1)
		go func() {
			defer wait.Done()
			for i := 0; i < 100; i++ {
				if square(i) != i*i {
					fmt.Println("wrong square of", i)
					os.Exit(1)
				}
			}
		}()
	}
	wait.Wait()
	if built.Load() != 1 {
		fmt.Println("built", built.Load(), "times")
		os.Exit(1)
	}
	fmt.Println("ok")
}
