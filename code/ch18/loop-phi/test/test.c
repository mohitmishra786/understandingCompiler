#include "check.h"
int fullest(const int *, int), ref_fullest(const int *, int);

int main(void)
{
    int x[20];
    for (int t = 0; t < 100000; t++) {
        for (int i = 0; i < 20; i++)
            x[i] = random_below(2000) - 1000;
        CHECK_SAME(fullest(x, t % 21), ref_fullest(x, t % 21), t);
    }
    puts("ok");
}
