#include "check.h"
long total(const int *, long), total_rs(const int *, size_t);

int main(void)
{
    for (int round = 0; round < 20000; round++) {
        int x[100];
        long n = round % 100, want = 0;
        for (int i = 0; i < 100; i++) {
            x[i] = (int)random_u32();
            want += i < n ? x[i] : 0;
        }
        CHECK_SAME(total(x, n), want, n);
        CHECK_SAME(total_rs(x, (size_t)n), want, n);
    }
    puts("ok");
}
