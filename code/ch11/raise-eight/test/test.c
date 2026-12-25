#include "check.h"
void raise(int *, int), ref_raise(int *, int);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        int x[10], want[10], by = random_below(1000) - 500;
        for (int k = 0; k < 10; k++) {
            x[k] = random_below(1 << 30);
            want[k] = x[k] + (k >= 1 && k <= 8 ? by : 0);
        }
        (i % 2 ? raise : ref_raise)(x + 1, by);
        CHECK_BYTES(x, want, sizeof x, i);
    }
    puts("ok");
}
