#include "check.h"
long first(const int *, long), second(const int *, long);
int third(int, int);

int main(void)
{
    int a[50];
    for (int round = 0; round < 20000; round++) {
        long n = random_below(51), i = random_below(49), smallest = 0;
        for (int k = 0; k < 50; k++) {
            a[k] = random_below(2000) - 500;
            if (k < n && a[k] < smallest)
                smallest = a[k];
        }
        CHECK_SAME(first(a, i), a[i] + a[i + 1], i);
        CHECK_SAME(second(a, n), smallest, n);
        CHECK_SAME(third(a[0], a[1]), abs(a[0] - a[1]), a[0]);
    }
    return 0;
}
