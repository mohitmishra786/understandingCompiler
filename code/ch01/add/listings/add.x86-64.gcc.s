# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/add.c
add:
    lea     eax, [rdi+rsi]        # add both and put the sum into eax
    ret                           # go back to the caller
