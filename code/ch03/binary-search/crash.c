/* Searches for a number that is smaller than all elements. */
#include <stddef.h>
#include <stdio.h>
long find_broken(const int *a, size_t size, int key);

int main(void)
{
    static const int prices[] = {120, 250, 400, 980};
    printf("250 is at %ld\n", find_broken(prices, 4, 250));
    fflush(stdout);
    printf("100 is at %ld\n", find_broken(prices, 4, 100));
}
