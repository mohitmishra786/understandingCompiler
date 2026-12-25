# Two functions, one name

## Question

Two libraries define `level`. Which one does the program get?

## Hint

The linker takes a file out of an archive only if a name is missing.

## Explanation

Two object files with the same name are an error, because the linker has to take both. With
archives it takes the first one, then nothing is missing, and it never looks at the second.
There is no message. With the order of the arguments the result changes.

## Answer

The first one on the command line, without a warning.
