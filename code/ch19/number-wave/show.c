/* How often a number comes from memory, for one table times another. */
#include "c/wave.h"
#include <stdio.h>
static int a[MOST * MOST], b[MOST * MOST], c[MOST * MOST];

int main(void)
{
    printf("%4s %11s %15s %15s %6s\n", "n", "products", "loads, one by", "loads, array", "steps");
    printf("%4s %11s %15s %15s %6s\n", "", "", "one", "", "");
    for (int n = 4; n <= MOST; n *= 8) {
        for (int i = 0; i < n * n; i++)
            a[i] = i % 7, b[i] = i % 5;
        long products = (long)n * n * n;
        printf("%4d %11ld %15ld %15ld %6d\n", n, products, 2 * products, 2L * n * n, multiply(a, b, c, n));
    }
}
