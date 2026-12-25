# The wall in four languages

## Question

The same two files in C++, Rust, Go and Zig. Which compiler sees both without a special
option?

## Hint

What does the compiler get in one step: a file, a package, or the program?

## Explanation

- C++: the function stands in a header, so each file that needs it has the text.
- Rust: a crate is one step. A crate also stores the bodies of small and of generic
  functions for its users. Larger ones need `-C lto`.
- Go: a package is one step. The file for its users holds the bodies of all functions
  that are cheap enough to expand.
- Zig 0.17.1: the program is one step, and there is no wall.

`check.sh` builds all of them.

`mixed` has the same sensor in C, for a Zig and a Rust program. Clang, rustc and Zig 0.17.1
all use LLVM, so they write the same form into their object files, and link-time
optimization removes this wall too.

## Answer

Zig always, C++ for headers, Rust and Go for small functions.
