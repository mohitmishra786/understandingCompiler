/* Ask for ten parts. Behind the four lie seven numbers of somebody else. */
#include <stdio.h>
struct order { int part[4], paid; };
int total(const struct order *o, int n), used(const struct order *o, int n);

int main(void)
{
    struct { struct order o; int other[6]; } x = {{{1, 2, 3, 4}, 5}, {6, 7, 8, 9, 10}};
    printf("total %d, used %d\n", total(&x.o, 10), used(&x.o, 10));
}
