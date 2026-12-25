# A set in a register

## Question

Five comparisons decide whether a letter is a vowel. How can the machine do it
with one?

## Hint

A register has 32 or 64 bits, and the alphabet has 26 letters.

## Explanation

Give each letter a place: a is 0, b is 1, up to 25 for z. A number of 32 bits
can then say yes or no for each of them. For the vowels the places 0, 4, 8, 14
and 20 are ones. This is 1065233.

To ask whether a letter is in the set, move its bit to the right end or let `bt`
copy it into the carry flag. In front of this the place has to be checked, since
a character below a or far above z has no place in the register. One unsigned
comparison is enough for that, as in chapter 3.

Compilers find this by themselves when many comparisons with constants stand
side by side. The large constant in the listing is the set.

## Answer

One range check and one look at a bit of a constant.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kVtugzAQRbcydaUAETSY9BER4KcL6AJChIhxwRKxkY37SrL3mkDeUvi5157RjC9ngxRVigmuULjYIFagELuoznmp85KiEBHkIiW0JN3hkXFS64JCpNpiJUT9VCUpT3lngansS3zT2iZVLoE4Kd%2BkHMwnaaslBwJxDFZuwXY7eHrm2ZkXZ15b85TvbpZkq9%2Bsynlxs0xzxUpOC2jqnFCIwT7edK0OAa97xBwmY8jNOPBd%2BOs0eIHx5GrGfpUyQ7CGKAIftoN7PrrZ0eHTZeDPL6L3b4lgGsBoBPYwNkmGwgiw06c0P5uIdcNqKk9AECnxa2BKoml7Usj7CMAzDGKC39DOPfSRDlwwxbM7zctDe3DBWWrVXqBecJGtTb2my5Q3egX0p6UmS4reUwSf%2FIRCKpuEoGcOeAnsKQ0s1nlLKqoebOLCak%2FeCO2F9SJ60ZZzJ7%2FE2Pf9q0xdkuXuH5lq1io%3D)
