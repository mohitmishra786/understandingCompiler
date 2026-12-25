/* Try all shifts. For each one take the multiplier that is just large enough
 * and look for the first of the 256 inputs with a wrong result. */
#include <stdio.h>
#include <stdlib.h>

// ANCHOR: search
static int first_wrong(int divisor, int multiplier, int shift)
{
    for (int x = 0; x < 256; x++)
        if (x * multiplier >> shift != x / divisor)
            return x;
    return -1;
}
// ANCHOR_END: search

int main(int argc, char **argv)
{
    int divisor = argc > 1 ? atoi(argv[1]) : 7;
    puts("shift  multiplier  excess  first wrong input");
    for (int shift = 8; shift <= 13; shift++) {
        int power = 1 << shift, multiplier = (power + divisor - 1) / divisor;
        int wrong = first_wrong(divisor, multiplier, shift);
        printf("%5d %11d %7d  ", shift, multiplier, multiplier * divisor - power);
        if (wrong < 0)
            puts("none");
        else
            printf("%d\n", wrong);
    }
}
