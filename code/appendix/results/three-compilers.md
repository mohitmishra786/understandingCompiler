| Question | Section | GCC | Clang | MSVC |
|---|---|---|---|---|
| Divide by 7 without a division? | 4.10 | yes, 8 | yes, 9 | yes, 8 |
| Choose without a jump? | 5.5 | yes, 4 | yes, 4 | yes, 4 |
| See a rotation in two shifts? | 5.8 | yes, 3 | yes, 3 | yes, 3 |
| Make one load of four? | 5.8 | yes, 3 | yes, 3 | no, 11 |
| Compute a loop in advance? | 9.1 | yes, 2 | yes, 2 | no, 32 |
| Replace 1 + 2 + ... + n by a formula? | 6.13 | no, 20 | yes, 11 | no, 18 |
| Add several `int` at once? | 11.1 | no, 12 | yes, 39 | yes, 57 |
| Add several `float` at once? | 11.4 | no, 20 | no, 35 | no, 21 |
| Call `memset` for a loop of zeros? | 6.13 | yes, 7 | yes, 7 | yes, 7 |
| Turn a call at the end into a jump? | 7.6 | yes, 15 | yes, 12 | yes, 9 |
| The same with an addition behind it? | 7.7 | yes, 21 | yes, 21 | no, 24 |
| Answer `x + 1 > x` in advance? | 12.2 | yes, 2 | yes, 2 | no, 5 |
| Drop a check behind the use? | 12.4 | yes, 2 | yes, 2 | no, 5 |
| Trust that types do not share a place? | 12.6 | yes, 4 | yes, 4 | no, 5 |
| Leave out `malloc` and `free`? | 8.12 | yes, 2 | yes, 2 | no, 17 |
