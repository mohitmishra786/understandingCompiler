package main

import "fmt"

type person struct {
	mother, father *person
	age            int
}

func ages(p *person) int {
	if p == nil {
		return 0
	}
	return p.age + ages(p.mother) + ages(p.father)
}

func main() {
	a, b := &person{age: 60}, &person{age: 58}
	if ages(&person{a, b, 30}) != 148 {
		panic("wrong sum")
	}
	fmt.Println("ok")
}
