package main

import "fmt"

// ANCHOR: grid
//go:noinline
func cell(grid *[8][10]int32, row, column int) int32 {
	return grid[row][column]
}

//go:noinline
func cellRows(rows [][]int32, row, column int) int32 {
	return rows[row][column]
}

// ANCHOR_END: grid

func main() {
	var grid [8][10]int32
	rows := make([][]int32, 8)
	for r := range grid {
		for c := range grid[r] {
			grid[r][c] = int32(100*r + c)
		}
		rows[r] = grid[r][:]
	}
	for r := range grid {
		for c := range grid[r] {
			if cell(&grid, r, c) != int32(100*r+c) || cellRows(rows, r, c) != int32(100*r+c) {
				panic(fmt.Sprint(r, c))
			}
		}
	}
	fmt.Println("ok")
}
