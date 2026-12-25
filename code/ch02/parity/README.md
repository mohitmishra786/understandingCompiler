# A table that wins alone

## Question

A table with 65536 answers gives the parity of a number with one load. Folding
the number needs about eight simple instructions. Which one is faster?

## Hint

Where does the table live, and what else wants to be there?

## Explanation

The table takes 64 KiB. The nearest cache of most processors holds 32 or 48
KiB, and it is shared by all data that the program uses.

A benchmark that does nothing else fills the caches with the table and
measures its best case. In a program that reads other data between two
calls, the table is pushed out, and each lookup may have to go further away.
The folding needs no memory, so it does not care.

`bench.c` measures both situations. In the second one four lines of other data
are read after each call, and the last line shows the time of this other work
alone, so that you can subtract it.

## Answer

It depends on the rest of the program. The results for the machines of the
book are in `ch02/results`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9ketuAiEQhV9lQpPGNV7KWqmX6iv0T%2F%2B51uyy7EqyDgbYdo3x3Tt4ibU2hQQCZ%2BbjkLNnTjmnDTo2WeyZztmEd1iVYlmnpWITJlmHOVNbGQ4PGmVV5wpenc81%2Bt56nmCC%2FTZw0AWkCCbPAetNpiyYAjLtHWgHTvkevK8V%2BDSrFKxNlTvwdE7RfVFpYWyC0Ab1qezuRz8XR0QP2v0EVeOVRajp3dHKwza12u9WR%2BJCDIcDsZwGMyRftOwst0LPIKamJkpwT0%2FRsMrXhLvBHAu5WPmo1cAH0DKfk4koCujDPb2gj2gs%2F%2BQTYAZnwPT31eju5nl6Y6v11IjxWASFXDwCH0ZR2E4%2BKBNpNltdKXvNjcmSi5gks%2FWnQFn3LYYuRTWT%2FIUdOpc6GfKNB3z0T%2FGS5jc2n6wN)
