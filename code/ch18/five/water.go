package main

func water(wet int32) int32 {
	dry := 10 - wet
	if dry < 0 {
		dry = 0
	}
	return dry * 2
}

func main() {
	println(water(3), water(12))
}
