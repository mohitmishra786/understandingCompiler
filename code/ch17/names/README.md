# The same function in five languages

## Question

Two functions in C++ may have the same name. How can the linker tell them apart?

## Hint

`nm` shows the names that the linker sees.

## Explanation

The linker compares names, letter by letter, and knows nothing about types. So C++ and Rust put
more into the name: the types of the arguments, or the path of the module. Go writes the
package in front. `nm -C` turns such names back into readable ones. `extern "C"` in C++,
`#[no_mangle]` in Rust and `export` in Zig give a function its plain name, so that other
languages can call it.

## Answer

The compiler writes different names into the object file.
