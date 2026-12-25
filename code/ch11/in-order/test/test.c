#include "check.h"
void add_previous(int *, long), add_next(int *, long), add_eighth(int *, long);
void ref_add_previous(int *, long), ref_add_next(int *, long), ref_add_eighth(int *, long);

int main(void)
{
    for (int round = 0; round < 20000; round++) {
        int x[70], y[70];
        long n = round % 70;
        for (int i = 0; i < 70; i++)
            x[i] = y[i] = random_below(100);
        add_previous(x, n), ref_add_previous(y, n);
        CHECK_BYTES(x, y, sizeof x, n);
        for (int i = 0; i < 70; i++)
            x[i] = y[i] = random_below(1000);
        add_next(x, n), ref_add_next(y, n);
        CHECK_BYTES(x, y, sizeof x, n);
        add_eighth(x, n), ref_add_eighth(y, n);
        CHECK_BYTES(x, y, sizeof x, n);
    }
    puts("ok");
}
