# A hundred and forty passes

## Question

How many steps does Clang need for four lines?

## Hint

Let it print the name of each pass.

## Explanation

`count.sh` counts the passes over the function `water`, and prints the names of those that run
more than twice. `again.sh` takes a folder with C files, optimizes each file twice, and says
how many changed the second time.

## Answer

146 with Clang 23.1.8, and most of them change nothing.
