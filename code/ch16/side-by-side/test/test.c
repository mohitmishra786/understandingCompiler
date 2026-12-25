#include "check.h"
struct range { double low, high; };
struct range interval(const double *, int);

int main(void)
{
    double x[101];
    for (int i = 0; i < 101; i++)
        x[i] = 100;
    struct range r = interval(x, 101);
    CHECK_SAME(r.low, 100, 0);
    CHECK_SAME(r.high, 100, 1);
    int inside = 0;
    for (int t = 0; t < 200; t++) {
        for (int i = 0; i < 101; i++)
            x[i] = random_below(1001);
        r = interval(x, 101);
        inside += r.low <= 500 && 500 <= r.high;
    }
    CHECK_SAME(inside > 170, 1, inside);
    puts("ok");
}
