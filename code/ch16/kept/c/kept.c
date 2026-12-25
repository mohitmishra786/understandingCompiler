#include "kept.h"

// ANCHOR: digits
/* How many digits has this number? */
static int digits(unsigned n)
{
    int count = 1;
    for (; n > 9; n /= 10)
        count++;
    return count;
}
// ANCHOR_END: digits

// ANCHOR: naive
void naive(int rounds)
{
    for (int i = 0; i < rounds; i++)
        digits(271828);
}
// ANCHOR_END: naive

// ANCHOR: used
/* Tell the compiler that somebody needs x. It is no instruction. */
static inline void use(int x)
{
    __asm__ volatile("" : : "r"(x));
}

void used(int rounds)
{
    for (int i = 0; i < rounds; i++)
        use(digits(271828));
}
// ANCHOR_END: used

// ANCHOR: hidden
/* Tell the compiler that x may be another number now. */
static inline unsigned hide(unsigned x)
{
    __asm__ volatile("" : "+r"(x));
    return x;
}

void hidden(int rounds)
{
    for (int i = 0; i < rounds; i++)
        use(digits(hide(271828)));
}
// ANCHOR_END: hidden

int digits_c(unsigned n)
{
    return digits(n);
}
