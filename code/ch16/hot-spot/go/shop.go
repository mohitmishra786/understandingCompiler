// The same shop in Go. With a file as the argument, write a profile there.
package main

import (
	"fmt"
	"os"
	"runtime/pprof"
	"strconv"
	"strings"
)

type article struct {
	code  string
	price int
}

//go:noinline
func find(shelf []article, code string) *article {
	for i := range shelf {
		if shelf[i].code == code {
			return &shelf[i]
		}
	}
	return nil
}

//go:noinline
func checksum(text string) uint32 {
	sum := uint32(0)
	for i := range len(text) {
		sum = sum*31 + uint32(text[i])
	}
	return sum
}

func day(shelf []article, orders []string) (sum uint32) {
	for _, order := range orders {
		code, count, _ := strings.Cut(order, " ")
		pieces, _ := strconv.Atoi(count)
		a := find(shelf, code)
		sum += checksum(fmt.Sprintf("%-12s %4d x %6d", a.code, pieces, a.price))
	}
	return sum
}

func main() {
	var shelf []article
	var orders []string
	for i := range 400 {
		shelf = append(shelf, article{fmt.Sprintf("ART-%05d", i*7919%100000), 100 + i*13%9000})
	}
	for i := range 20000 {
		orders = append(orders, fmt.Sprintf("%s %d", shelf[i*31%400].code, 1+i%9))
	}
	first := day(shelf, orders)
	if len(os.Args) > 1 {
		file, _ := os.Create(os.Args[1])
		pprof.StartCPUProfile(file)
		for range 60 {
			if day(shelf, orders) != first {
				panic("two results")
			}
		}
		pprof.StopCPUProfile()
	}
	fmt.Println("ok")
}
