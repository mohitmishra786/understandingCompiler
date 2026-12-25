package main

import (
	"fmt"
	"sync"
)

// ANCHOR: tickets
var last int

func draw(wait *sync.WaitGroup) {
	defer wait.Done()
	last++
}

// ANCHOR_END: tickets

func main() {
	var wait sync.WaitGroup
	wait.Add(2)
	go draw(&wait)
	go draw(&wait)
	wait.Wait()
	fmt.Println("last ticket:", last)
}
