# A function in another file

## Question

A loop calls a small function for each number. The function stands in another file.
What does the compiler do with the call?

## Hint

The compiler gets one file at a time.

## Explanation

Without link-time optimization `station.c` is translated before anybody looks at
`sensor.c`. The call stays, and each round pays for it. A call to an unknown function
also forbids to compute several numbers at once.

With `-flto` the object files hold the compiler's own form of the program. The linker
collects them, and the compiler works on both files together. The function is expanded
in the loop, and the loop uses vectors.

## Answer

It keeps the call, unless you build with `-flto`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUMtug0AM%2FBXLJ2hAKrRKK2j6C%2FmAkAPdbNBKxButF%2BWA8u%2BxeSg9VfUebM%2BM7dWMyJbZeWKsDiO6E1ZFhn1L3dB2Fis0mCH7IRhtHEUwtmc3cKJ1aG9p3ZCWtzZcLMfEyKoIirwIm00Vqeg%2FsobGhkBC2x%2FRwQ7y7Xs9g2cfYDrrBH6tJX0BSdpsUljm1lkdXD8q%2Bw%2FumNa%2FFGdIInxPF9InrLEcjYv6Pqdg4xBoIoUQUEwx%2FnJ1vQ1P49B0xbYUyl%2Fj7Cjm%2BxJyjqedKT7wnq06owaXb8XnH%2BKjvAfbt36d)
