# One function by hand

## Question

`count * price + shipping` with the values 6, 7 and 5. Which registers hold
which numbers after each instruction?

## Hint

The arguments arrive in `edi`, `esi` and `edx`. The result has to be in `eax`.

## Explanation

Two operations are asked for, so two instructions do the work. `imul edi, esi`
multiplies the two registers and writes the product into the first one. The
old value 6 is lost, and nobody needs it any more. `lea eax, [rdi+rdx]` adds
the product and the third argument and writes the sum into `eax`, where the
caller expects it. `ret` goes back.

On Arm64 one instruction does both steps. `madd w0, w0, w1, w2` multiplies two
registers and adds a third one.

## Answer

After `imul`: `edi` is 42. After `lea`: `eax` is 47. The other registers do not
change.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9jk0KAjEMRq9SsvKns%2BgIKiOewQNYkSFTamFMS9OuBu9uS1F3JpvvIw%2FyFmDD7DwxDNcF3ASDkjCPZPNoDQyAIIF9jliLoyR8nEy8J5%2FGeVU7%2BkxJihpDdGha5IcLwZFda1o0iTLRpByp4WLTWLH9gidNL03lGfpncLOJPyFAq%2FZ9OfmQmil0l150nKYzqgO85IfDKt7v1PEPfCv7BvxIUKE%3D)
