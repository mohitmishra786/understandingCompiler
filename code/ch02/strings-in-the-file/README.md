# Two texts in ten bytes

## Question

A function returns `"ready"` or `"not ready"`. With the zero byte at the end,
these texts have 6 and 10 bytes. How many bytes of the finished program do
they take?

## Hint

Write both texts under each other, aligned at their ends.

## Explanation

The texts do not fit into instructions. The compiler puts them into a part of
the object file that holds constants, `.rodata`, and the code refers to them
by their distance from the instruction pointer.

A C string ends with a zero byte, and its address is that of its first
character. "ready" is the end of "not ready". So the linker keeps the longer
text and lets the shorter one start in its middle.

The function `average` needs the constant 0.5. An instruction for floats
cannot contain a number, so 0.5 lies in the same part of the file.

`objdump -dr` shows the open places in the object file, and `readelf -p` prints
the texts.

## Answer

Ten.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9T1sKwkAMvErIV61VbMUHFfEIHsAVWbehFmpWdlNRSu%2FuahU%2FBJOfmWSYZFr05H1l2WO%2Ba7EqME8TrDWXjS4JczSYoLeNMy8SdALmpB3EXrTQQegmUcUCjnRxHyhuFUMoR9I47qewAYUvpBDygNm%2B9QpXijvFigvbHGsCfSUX7kYfmsAbHX%2BsIw3DMIYYJuNZbxNeNfZ8qWpy3zhoynSehZW9SJ8TR9sMRl6KtUkX2CUfnXnGzqbp8o94H%2FoBm8FjLw%3D%3D)
