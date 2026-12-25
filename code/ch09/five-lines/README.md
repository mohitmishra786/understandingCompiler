# Five lines without a question

## Question

How much of this function is left when the program runs?

## Hint

Write the value of each variable next to its line.

## Explanation

`free` and `cents_per_hour` never change, so each later use can be replaced by
the number. Then `240 / 60` has two known operands, and the compiler divides.
Only `minutes` is unknown. `(minutes - 15) * 4` remains.

In the second function everything is known, also the answer to the question.

## Answer

A subtraction and a multiplication by 4, which fit into one `lea`. The second
function returns 10080.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9keFqgzAUhV8l3F%2B2KDNua4eje4U9wBwlxFsb2l4liRtD%2Bu67MR3VMpr8iec7nHvwDuDQOdOSg%2FJjAFNDKVM4Kmp61SCUoCEF1%2FZWhw9DXnTKHgw1SXifDPUe3aKioSLBJ4g7iyg2Qj6%2FXjWN5N22Q7vdcxbT4im%2Fxaze2B7EaurqlKnZdBkqsnHShVv0vaVoWcYcJueKKpoUHaO%2FEQ%2FJV2vqee0w0Y3NJiNr9cNSRMt5mxDDbM06u%2F7ATiQjeBMy57OI8qRhoPPOeSzK%2F1m3p84c0V53AbqRq4JR2%2Fm4JMjeC5E5X2%2B0XMM5vePL%2F%2FPpsNviUb7cCf3k%2Bwsusqci)
