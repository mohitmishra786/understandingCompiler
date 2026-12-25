# More values than registers

## Question

What happens if more values are needed than there are registers?

## Hint

The stack has room.

## Explanation

`make.awk` writes a function that needs n values at the same time. `count.sh` counts the stores
into the frame and the loads from it.

## Answer

The compiler writes the rest into the frame and reads it back.
