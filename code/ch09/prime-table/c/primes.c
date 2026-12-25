#include <stdbool.h>

// ANCHOR: table
static bool prime[256];

void fill_primes(void) /* somebody has to call this first */
{
    for (int n = 2; n < 256; n++) {
        prime[n] = true;
        for (int d = 2; d * d <= n; d++)
            if (n % d == 0)
                prime[n] = false;
    }
}

bool prime_c(unsigned char n)
{
    return prime[n];
}
// ANCHOR_END: table
