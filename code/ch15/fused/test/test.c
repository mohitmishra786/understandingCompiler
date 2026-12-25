#include "check.h"
double change(double, double, double), change_cpp(double, double, double);
double change_rs(double, double, double), change_zig(double, double, double);

int main(void)
{
    /* Small whole numbers and halves are exact, so all versions must agree. */
    for (int i = 0; i < 100000; i++) {
        int pieces = random_below(1000), half = random_below(1000), paid = random_below(1000000);
        double want = paid - pieces * half * 0.5;
        CHECK_SAME(change(pieces, half * 0.5, paid) == want, 1, i);
        CHECK_SAME(change_cpp(pieces, half * 0.5, paid) == want, 1, i);
        CHECK_SAME(change_rs(pieces, half * 0.5, paid) == want, 1, i);
        CHECK_SAME(change_zig(pieces, half * 0.5, paid) == want, 1, i);
    }
    puts("ok");
}
