package main

import (
	"fmt"
	"unsafe"
)

type ticket struct {
	paid  bool
	price float64
	used  bool
	seat  int32
}

func main() {
	var t ticket
	fmt.Printf("Go   ticket  %d bytes: paid %d, price %d, used %d, seat %d\n",
		unsafe.Sizeof(t), unsafe.Offsetof(t.paid), unsafe.Offsetof(t.price),
		unsafe.Offsetof(t.used), unsafe.Offsetof(t.seat))
	if unsafe.Sizeof(t) != 24 {
		panic("another size")
	}
	fmt.Println("ok")
}
