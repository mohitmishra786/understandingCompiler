# Is the point inside?

## Question

`&&` stops at the first answer that is "no". Does that make it faster than `&`?

## Hint

What does "stop" mean for the instructions?

## Explanation

To stop early is a jump, and a jump has to be guessed. In `inside` GCC makes three
of them. `inside_all` does all four comparisons and combines the answers. It has
no jump and always takes the same time.

If the first question nearly always gives the same answer, `&&` is good. If the
points are spread at random, `&` is safer. `&` is only allowed if all four
questions may be asked. `p && p->x > 0` cannot be changed.

## Answer

Only when the jumps can be guessed.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUm1qwzAMvYrQIDTDGSSDraRtrrADzGOkjpMaXDvYDrSE3H123NG0P0Yn%2FxDP%2BnoPaUTLrRVaWSw%2FRxQNljlBWatuqDuOJTIkaPVgWABPQjE5NBy21jV7reXLoaKKKuvMwBy0gssGRhDKgeStI2BEd%2FDO6Z7AXjunjxuYNlSFWp9mRcNXzA93cNPiuSVzk1N05%2FS25LuW8tGy%2F8%2BiaqQKvBnuBqPgBNUO2qwKiiBJPN4GOEsL%2BHyJe5ERzuGLWqqmOw4Pk7%2FnsVoSSSEJH1cmacydzYcWpNKIF6zSSMtvluljLyQ31%2B0j6%2FK3wod07%2BJZYPZRQOYXvmP5O07kN4%2BFKyle8%2FUfyV%2F%2B%2FQBU6cU2)
