/* One number of 64 bits, and two pointers to it. */
#include <stdio.h>
long both(long *a, void *b);

int main(void)
{
    long n = 0;
    printf("returned %ld", both(&n, &n));
    printf(", in memory %ld\n", n);
}
