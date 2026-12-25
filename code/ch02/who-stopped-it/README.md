# The loop that waits for itself

## Question

`smooth` and `blur` contain the same formula. Clang computes `blur` with
vector instructions and `smooth` one number at a time. How do you find out why
without reading the assembly?

## Hint

Which values does round `i` read, and which round has written them?

## Explanation

`-Rpass=loop-vectorize` reports each loop that became vector code, and
`-Rpass-analysis=loop-vectorize` gives the reason for the others. GCC has
`-fopt-info-vec` and `-fopt-info-vec-missed`. rustc uses the same library as
Clang and passes the options on, with `-C llvm-args=-pass-remarks=loop-vectorize`
and `-C debuginfo=1`.

In `smooth` round `i` reads `x[i - 1]`, which round `i - 1` has just written.
Four rounds at once would read values that are not ready. The remark says
this in the words of the compiler: the memory operations depend on each other.

`blur` reads from one array and writes to another. In C the keyword `restrict`
is the promise that the two do not overlap, so all rounds are independent. In
Rust the types say it: nobody else can use the memory behind a `&mut`.

The remark is about the algorithm. No option makes `smooth` parallel, because
its result is defined by the order.

## Answer

Ask for the remarks. `smooth` reads what the round before has written, and
`blur` does not.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlU9uOmzAQ%2FZWRK1VAgA2JehHbPFV9rtTXgCIvmMSqsZFtErpR%2Fr1jINdtlFblxQwzw5w553hPDDOGK2lIutwTXpI0CYmgct3SNSMpKUhIjGp14YKnAL7RYgNbKloG3EDNO1bCjtsN2A0DUyuFZ3kskFBpJS2oCriNIXjK5FbxcqzzKqGohaALQSi5hkK10vqZ3GcS8KmUBq9PcFhA8ozHl6EGXycTf6hyT7fkOZZM4w8VBEM0uYgggiR%2FzuQhk5l8tILSfM0lFY9WeBGtPi6gmbGaF1jU2hAhSmPhNvXfS%2BK%2F%2F3pN1KxQdcMF02ddSVE4XWfz5DPmVWMH1Un0fQbRj4YasxBKNdGWFRZZeGXj16jmxrDyTpIiV78Mf9trbLkokk%2FkEB7Hr5OPs5vJc4gqjCMuK%2BWaIyrERWt%2BbJ5deVK3xl7asmlfoJJHV3UpvK9bC8tqPst9uCCaOzmTOO5iwaR3Sl1b6Iraa2Zd4WH00TiztwFKczkzBAfh7XhPhdBQrn0HA3tibpleYZvnx%2BYnb7zEj1%2Fx6OIdl6XaGW%2FmX4EM1Ami%2B88yOaPs4%2BktyHdLqVY1EidYPkBupaEVA9bhaAkZ%2BZqRM3UrbRx7gdsE0YeDEVNoDSp6QjLSjCKlqRG8YGmKV6ReabpbNVRb06%2FUjd2%2B%2F69YHKUOSc%2FqGYsDNl6tu9B6NR4AG%2B%2BogxbC%2FdrbBf58pXSSTKfTG1M73%2BaH3%2FnJuF8%3D)
