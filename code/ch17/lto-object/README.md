# An object file without code

## Question

What is in an object file that was made with `-flto`?

## Hint

Look at the size of `.text`.

## Explanation

GCC writes its own form of the function into sections with names like `.gnu.lto_`, and `.text`
stays empty. The symbol table is there, so the linker sees the names as always. Clang does not
even write an ELF file: its object file is LLVM bitcode and begins with the letters BC.

## Answer

The compiler's own form of each function. The machine code is made when the program is linked.
