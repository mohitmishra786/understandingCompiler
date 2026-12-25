#include <stdio.h>

// ANCHOR: bill
__attribute__((noinline)) int bill(int hours, int rate)
{
    int base = hours * rate;
    int extra = base / 10;
    int total = base + extra + 25;
    return total;
}
// ANCHOR_END: bill

#ifdef WITH_MAIN
int main(void)
{
    printf("%d\n", bill(6, 40));
}
#endif
