# A frame with everything in it

## Question

`report` has three arguments, an array of 40 bytes and three calls. What has
to be on its stack?

## Hint

Which values are needed after a call? Which variable needs an address?

## Explanation

The array needs an address, because `fill` writes to it. So it lies on the
stack.

`a`, `b`, `c` and the first result are needed after a call. A call may destroy
every register except `rbx`, `rbp` and `r12` to `r15`. So these values move to
such registers, and the function has to restore what was in them. That is why
it starts with several `push` and ends with as many `pop`, in the opposite
order.

The number in `sub rsp` is larger than 40. `rsp` has to be a multiple of 16
at each call, so a few bytes stay unused.

With `-fno-omit-frame-pointer` the function also copies `rsp` to `rbp` at the
start. The old values of `rbp` then form a chain through all active functions,
which profilers and debuggers can follow. It costs three instructions and one
register.

## Answer

The array, the old values of the saved registers, and a few unused bytes.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkEFugzAQRa9izQpSkAqt2oooZ8gBQhbOMBAr4EG2iaqi3L0GjNq0XdRejMbz5vvrj2DJWsXaQnEYQVVQZAm0UjeDbAgKQEjA8mBwaq6sKlGrto3wLI3YOHp3iWhZN8KqD4q3pZ4bPBNeIvSqTvwiZainCQ8Lhno2Lrqfh4pxqcdSC39mrUnq8Px43C5vs51FfvLA9QzEYTor1Mp4I7tga2H9L6c7yJL3W%2F2gvAdcKUNuMDqIbVb%2BQUg%2Fv5Xa54Tc9aol85UlYJO95H7EvVtChnSfi9S6aofZK9ySlcMp8%2Fwpe%2FsP%2FLdorTnlTrm0NrKjtGelHZlv%2B0d%2FPwFlT5%2Fa)
