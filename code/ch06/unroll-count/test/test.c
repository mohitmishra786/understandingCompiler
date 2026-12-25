#include "check.h"
typedef void add_fn(float *, const float *, const float *, long);
add_fn add, ref_add, add_four, ref_add_four;

int main(void)
{
    static float b[70], c[70], got[70], want[70];
    add_fn *others[] = {add, add_four, ref_add_four};
    for (int round = 0; round < 20000; round++) {
        long n = random_below(70);
        for (int i = 0; i < 70; i++) {
            b[i] = (float)(random_below(2001) - 1000) / 8;
            c[i] = (float)(random_below(2001) - 1000) / 8;
            want[i] = -1;
        }
        ref_add(want, b, c, n);
        for (int k = 0; k < 3; k++) {
            for (int i = 0; i < 70; i++)
                got[i] = -1;
            others[k](got, b, c, n);
            CHECK_BYTES(got, want, sizeof got, n);
        }
    }
    puts("ok");
}
