# The code of Understanding Compiler Optimization

Every example is a small folder with one question in it. [INDEX.md](INDEX.md)
lists them all. This folder needs nothing outside itself.

```text
ch04/div-by-7/
    README.md               the question, a hint, the explanation, the answer
    c/ cpp/ rust/ go/ zig/  the functions, at most 15 lines each
    test/                   compares them with a plain reference
    listings/               the assembly that the compilers wrote
```

Read the question, write down what you expect, and then open a listing. Its
name holds the function, the target and the compiler, as in
`div7.x86-64.gcc.s`. The first lines are the version and the command. The
notes behind the instructions are ours.

## Commands

```text
make ch04                  build and test chapter 4 with every compiler found
make exercise CH=04 N=1    test your answer to exercise 1 of chapter 4
make exercises-ch04        check that starters fail and solutions pass
make shell                 a shell with the pinned compilers, in Docker
make listings              make all listings again, inside that shell
```

You need Python 3.11, `make`, and GCC or Clang. Examples in other languages
are skipped when their compiler is missing. `make shell` needs Docker and
has everything: GCC 16.2, Clang 23.1.8, Rust 1.100.1, Go 1.26.12 and
Zig 0.17.1. With other versions the tests still pass, and the assembly may
differ. Then trust your own output and look for the reason.

The tests compile each C function twice, with optimization and without it
under another name, and compare the two on edge cases and random numbers.

## Exercises

Edit the starter in `ch04/exercises/`, then run `make exercise`. A complete
solution with comments is in `ch04/solutions/`.

## Results

`ch04/results/` has the output of programs and tools, and one folder for
each processor on which something was measured.

The license is MIT, see [LICENSE](LICENSE).
