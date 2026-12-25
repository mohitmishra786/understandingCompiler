# Ask the processor first

## Question

A program should use AVX-512 where it exists, and still run where it does not. How?

## Hint

Two versions of a function are no problem. Who chooses, and when?

## Explanation

With `target_clones` the compiler makes one copy of the function for each entry of
the list, and a resolver that asks the processor. The dynamic loader calls it once
and stores the address of the right copy.

In Rust `is_x86_feature_detected!` asks when the program runs, and remembers the
answer. The function with `#[target_feature]` may only be called where the answer
was yes, so the call is `unsafe`.

`show.c` prints what your processor can do. The example needs an x86-64 processor.

## Answer

Ask at the start, and keep the answer as an address.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9Ultu2zAQvMqWBQIylg1LTtxCrfvTA%2FQAlkDQ0kolQFECH45QR3cv9bDjBkj5Q3J3djkz3AuxaK1stSXp8UJkSdI4Ikro2osaSUoKEhHbelOMF86Fc0aevEPOKXXC1Oh4oVqNlmZEnPvnOKkyEsF0SeZTiZXwymWEMZbpAK7BtU4oWoRnHUjt4LGPYErogLhkGsKa7tY3cIDttzlUtQboFJdTNGzfQYdttWIzYlxjzeoA%2FVHmS51B540eEyEwZDpoKtqmkwrNm25S1PE%2BCam2c7MhZP1rB2vrykMRfyFDPkQzMvnHIeOtuzep0tApITXtU3g4yl2SM1j%2FALl%2FgkVZv5EODWWbRnT09eH8OibTtDJtQ8%2BMbQJPyiaimf58XFyuUAQRSFGLk8Ig%2F2oxyzMd3nyR7jcfIx%2B%2Fu9C6tu78CULh%2FBcfFskKpOX91%2F2VAS%2FRYeGw%2FERvFK7gcXltRYVwuWfEYJgBA6CyeA9%2FIzXlb7J1y5tgssJ8Zrq0xT5Yp4P4nxm5sefGjgIel4HaJRHoFLyVf%2FC9nFlt%2BNM0tUoWONvOjXjhnTAu9Am1jP1nTEwcb7fbd3MyTkc%2B%2FAWY4grk)
