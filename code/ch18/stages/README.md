# From text to program, with a file at each step

## Question

What does each step of a compiler write down?

## Hint

Every step can be stopped, and the result can be read.

## Explanation

`water` computes how much water a plant needs. The preprocessor replaces the name `LIMIT`, the
lexer cuts the text into words, and the parser builds a tree from them. After that comes LLVM
IR, then assembly, then an object file. Each one has the same function in another form.

## Answer

Text, words, a tree, LLVM IR, assembly, machine code.
