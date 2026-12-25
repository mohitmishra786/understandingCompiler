#include "check.h"
int total(int, int), total_inside(int, int), ref_total(int, int);

int main(void)
{
    for (int i = 0; i < 1000000; i++) {
        int a = random_below(50000000), b = random_below(50000000);
        CHECK_SAME(total(a, b), ref_total(a, b), i);
        CHECK_SAME(total_inside(a, b), ref_total(a, b), i);
    }
    puts("ok");
}
