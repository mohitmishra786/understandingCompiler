package main

import "fmt"

// ANCHOR: column
//go:noinline
func columnSum(grid []int32, rows, width, column int) int64 {
	total := int64(0)
	for r := 0; r < rows; r++ {
		total += int64(grid[r*width+column])
	}
	return total
}

// ANCHOR_END: column

func main() {
	grid := []int32{1, 2, 3, 10, 20, 30}
	if columnSum(grid, 2, 3, 1) != 22 || columnSum(grid, 0, 3, 1) != 0 {
		panic("wrong sum")
	}
	fmt.Println("ok")
}
