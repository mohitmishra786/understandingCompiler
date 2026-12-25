# A setting that nobody changes

## Question

`every` is a global number with the value 1, and nothing in the program changes it. May
the compiler use the 1?

## Hint

Who could change it? Who would have to know that?

## Explanation

While `total.c` is translated, any other file could change `every`. So it has to be
loaded, and the loop cannot know its step.

The linker sees all files. Nobody writes to `every`, and it is not visible outside of
the program. So with `-flto` the variable disappears, and its value stands in the code.

## Answer

Only when it sees the whole program.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UNsKwjAM%2FZWQJy8T3ASV6b7BD7A%2BjC6WwpZK24ky%2FHfTTfHN5CHknNPTJAMGCsE6DlieB7QNlnmGbc2mrw1hiRozDK73OjX0iOQZLEegO%2FnnQbHi1rGB6GLdzrT4xJFeeKobyyYbO54rHhSDxKgOfQcVrA8TdHUeZklmR1DKETiVZTV9M590KdJLgT%2FuZ3v5eHiKvUwmtAAvxTK1dt3NtuR%2Fm6E2%2BbYQyt3itDKuTgWsQmwqne%2FwlX11Ol2g2OT7P%2BKL5BsOA2QI)
