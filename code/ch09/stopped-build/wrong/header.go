package main

import "unsafe"

type header struct {
	kind   uint16
	length uint32
}

const _ = uint(6 - unsafe.Sizeof(header{}))

func main() {}
