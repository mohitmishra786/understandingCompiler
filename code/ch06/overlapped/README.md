# Rounds that overlap

## Question

A round loads, multiplies, adds and stores. Must the next round wait until all
of this is finished?

## Hint

Three numbers can be under way at once, each at another step.

## Explanation

`line_overlapped` starts the next number before the current one is finished. The
order of the instructions inside one round changes, and the start and the end
need some lines of their own.

A processor that executes instructions out of order does the same thing by
itself, for each loop, while the program runs. That is why the version by hand
gains nothing on such a machine. For smaller processors, which keep the order of
the program, it matters.

## Answer

No. But a large processor overlaps the rounds without your help.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUlFuwjAMvYqVrwHtoJ20TWWcgQPQagqJWyKCUyUp2oa4%2B9IWVtjYpDkfVvzi92zHB%2BbQOWXIsWx1YEqyLImY5lQ1vEKWMcEi5kxjRXvZGyVBK8K7UhvuYWzReauEBx6BCCQevgPr6BTaRqANVUCjnA45QbDSWLjrggoWMJsH9wIU3GQy6l%2B0xleqCPC6dWPYwgSSeU7HnHKajmFJCNY0JDMoFSm3AQ7U7NZoI9g12qtav4PfIBC%2B%2BbYELsMLv1FW3sN4mtNXT69mj1bzukb5n%2FaGQq%2Fs16ZDzQTKQUA18kCZdmUMObU1sgnUbcuzruW%2BbJRdKCnmf00PYkj7CcLhxwzP1P0Iz%2BAgeJIJkhfwhbYKmelZ%2F9g7vuo0b9P3YFJccQ8%2FGHZLmF2tNNph%2F5ioksc0QKb2%2FWKyeJlCXJKJvUWM9yi8seoDIXZeLkTyxI7ROVe0u5s%2BJM%2B3CS5y22tD1mgda2Nqd8FWhPMJ%2FRrwVg%3D%3D)
