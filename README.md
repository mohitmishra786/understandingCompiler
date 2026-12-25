# How Compilers Optimize Your Code: the code

The programs of the book *How Compilers Optimize Your Code: A Practical Guide
to Reading Assembly and Writing Faster Programs*. Each example is a small
folder with one question in it: a function, the assembly that the compilers
make of it, a test, and an explanation. They are in C, C++, Rust, Go and Zig,
and some in C#, Java and JavaScript.

This repository has the code only. The text of the book is not in it.

## Run the code

You need `make` and Docker:

```sh
git clone https://github.com/mohitmishra786/understandingCompiler
cd understandingCompiler/code
make shell                 # a shell with the pinned compilers
make ch04                  # inside: build and test the examples of chapter 4
make exercise CH=04 N=1    # test your answer to exercise 1 of chapter 4
```

Without Docker, `make ch04` uses the compilers that it finds. It needs Python
3.11 or later, and GCC or Clang. [`code/README.md`](code/README.md) has the
other commands.

[`code/INDEX.md`](code/INDEX.md) lists all 227 examples and 92 exercises.
Most of them have a link that opens them in Compiler Explorer, where you can
change them without installing anything.

## What is where

| Path | Content |
|---|---|
| `code/ch01/` to `code/ch19/` | the examples, exercises, solutions and results of each chapter |
| `code/appendix/` | the programs of the appendices |
| `code/examples.toml` | the list from which the tests and the listings are made |
| `code/docker/` | the containers with the compilers |
| `code/tools/` | the scripts that test the code and make the listings |

The listings come from GCC 16.2, Clang 23.1.8, Rust 1.100.1, Go 1.26.12 and
Zig 0.17.1. Listings from MSVC name their version. GitHub Actions tests every
example and makes these files again on x86-64 and Arm64, and runs tests on
Windows and macOS too.

## Mistakes

Please open an [issue](https://github.com/mohitmishra786/understandingCompiler/issues)
for a mistake in the code or in the book. If a listing on your machine
differs, include the compiler version and the command.

## License

MIT, for everything in this repository. See [LICENSE](LICENSE).
