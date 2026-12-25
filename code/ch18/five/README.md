# One function in five compilers

## Question

Do all compilers work with names that have one value?

## Hint

Each one can print its own form.

## Explanation

`water` in C, Rust, Go and Zig. GCC writes its form with `-fdump-tree`, Go with `GOSSAFUNC`, rustc
has MIR before LLVM IR, and Zig 0.17.1 hands its function to LLVM too.

## Answer

Nearly. The names differ, and the phi is in all of them except MIR.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kFFLwzAQx7%2FKEV%2FWsbC2e1A6q68OFB%2F0bRmjptcZaC8lSR0y%2Bt1Nlg3ZQPOS3N2fcL%2FfgVm0VmmyrFgfmKpZkc1YW9FuqHbICmYG69iMWT0YGeqbNelt5%2BctbgT1wwc0BPvKoZns0RWgFnkC%2FCHccBAE%2FrTooBsc1OYbSshS4OCjyzhUzbF%2FD%2Bk5Hk6MpqfMGK%2FQnEIuyNd%2BJam7XrVofjdnJsvSNPUz3bvIxPgrcI6dcmXbfnVcGTZuxlnM5xek8gKzxkYRwvPqZfXudxYkaD6FJ733KPIzEkOt0UIFvf%2FFASHWjzCdC1K%2BikqOL3SJoBNcaES4%2BPOVisnJRfKXCoNuMHRWsfzHhZSBLV9kd1c%2BcuBvcFTCgxLg1tWlzG6DmM34AxaToPg%3D)
