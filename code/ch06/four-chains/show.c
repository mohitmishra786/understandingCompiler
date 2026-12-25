/* The same eight numbers in two orders. */
#include <stdio.h>
float four_chains(const float *, long), one_chain(const float *, long);

int main(void)
{
    // ANCHOR: factors
    const float x[8] = {1e30f, 1e-30f, 1, 1, 1e30f, 1e-30f, 1, 1};
    // ANCHOR_END: factors
    printf("in the order of the source: %g\n", one_chain(x, 8));
    printf("with four chains:           %g\n", four_chains(x, 8));
}
