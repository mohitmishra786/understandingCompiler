#include <stddef.h>


// ANCHOR: signed
void twice(int *x, int first, int last)
{
    for (int i = first; i <= last; i++)
        x[i] *= 2;
}
// ANCHOR_END: signed

// ANCHOR: unsigned
void twice_u(int *x, unsigned first, unsigned last)
{
    for (unsigned i = first; i <= last; i++)
        x[i] *= 2;
}
// ANCHOR_END: unsigned

// ANCHOR: size
void twice_n(int *x, size_t n)
{
    for (size_t i = 0; i < n; i++)
        x[i] *= 2;
}
// ANCHOR_END: size
