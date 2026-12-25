/* Each round has one slow instruction. Which one does the profile name? */
#include <stdio.h>
#include <stdlib.h>
enum { N = 4096 };

// ANCHOR: share
__attribute__((noinline))
long share(const long *cake, const long *guests, int n)
{
    long left = 0;
    for (int i = 0; i < n; i++) {
        long rest = cake[i] % guests[i];
        left += rest ^ i;
    }
    return left;
}
// ANCHOR_END: share

int main(int argc, char **argv)
{
    static long cake[N], guests[N];
    for (int i = 0; i < N; i++) {
        cake[i] = 0x7000000000000000 - i * 977L;
        guests[i] = 3 + i % 50;
    }
    long sum = 0;
    for (int r = argc > 1 ? atoi(argv[1]) : 1; r > 0; r--) {
        sum += share(cake, guests, N);
        __asm__ volatile("" : : : "memory"); /* or one call would be enough for all rounds */
    }
    printf("%ld\n", sum);
}
