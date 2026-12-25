#include "check.h"
int mystery(const int *, unsigned long);

int main(void)
{
    int a[50];
    for (int round = 0; round < 20000; round++) {
        unsigned long n = (unsigned long)random_below(51);
        int want = 0;
        for (unsigned long i = 0; i < 50; i++)
            a[i] = random_below(41) - 20;
        for (unsigned long i = 0; i < n; i++)
            if (a[i] < 0)
                want -= a[i];
        CHECK_SAME(mystery(a, n), want, n);
    }
    return 0;
}
