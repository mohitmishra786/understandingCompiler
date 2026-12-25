# Memory for a moment

## Question

A function asks for memory, uses it and gives it back. Does the program have to
do that?

## Hint

Would anybody notice if the memory came from somewhere else?

## Explanation

For two fields, GCC, Clang and rustc keep the values in registers. Then nobody
reads the memory, and the calls of `malloc` and `free` are removed.

With a table and an index that comes from outside, the values have to be in
memory, and the calls stay. The version with an array on the stack is the one
you want.

## Answer

Not if the compiler can follow every value. Otherwise use the stack yourself.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrFVMGOmzAQ%2FZWp90I2EAVW3VZkk0P7AT30GFBEjEOskDGyjTZqxL93jGETutVeeigX4%2FGbmTcPnq%2FMCGOkQsPS7ZXJkqVxyOoCq7aoBEsZZyEzqtXcbR4k8rotBbwYW9ZyvzhuMrwPaolVH8yQNi23YJoC4QoSLRy0Oodg1Qq6lUO4WC2wssfgduzerJpleM0Q6Lkv82hgDeeirhUPjPwl1IFCs5UHygMEn8zMb9yjhW01wnI4N9HGdaAKbrkFraIQkRqqUHstTFtbivrTaEwdIActRPDWdujicyjWjZOV0lhSxu6OomgCTgpbaNHICkUJ%2FFhoeLyEUCusAG%2Fj9kKoFktqPzL3YCMEUpD78ZPPzyHE09kJ8H78KB5pKw1B3072tWl5AaRlPr%2FLckW2l63McwJNUh2zk888USYRoJdJruc9X%2Fsip3yilyM3layH%2F1UxYwt%2B%2BnfJehrE041yXXb%2FW4f3Y5O1uDo3shb6Zj%2FGq%2Fg5oSPVWO9LFv1IICLHrXn8hXXhiOPOpslT%2FPUDcD7Ck4mrdWvsvbEHl%2F3szTp%2BNnVOQT4lod9bNe76D%2FawRbU7U8Va5Bk27R7ExQqaL2PfMwYHHKy90ya4lRqrzCDauHVsVguyOIn6TV3SFMVr4Jm8XRnQjT%2BPWVi1eNVF09BVszPtPjALh5p9oKiO4%2BVy%2BYdKTpu8%2Bw2nKIqE)
