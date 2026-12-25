# Every way to expand four functions

## Question

Does a compiler find the best choice of calls to expand?

## Hint

Four functions that can each be expanded or not give only 16 programs. Build them all.

## Explanation

`sizes.sh` builds all 16 and sorts them by size. Then it lets the compiler decide. The compiler
looks at one call at a time, with rules that people wrote. Whether one expansion is good can
depend on another one, and that is hard to see from one call.

With 100 functions there would be 2 to the power of 100 programs. Nobody can build them all.

## Answer

Often it comes close. You can only know it for programs that are small enough to try everything.
