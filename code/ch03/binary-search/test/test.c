#include "check.h"
long find(const int *, size_t, int), ref_find(const int *, size_t, int), find_broken(const int *, size_t, int);
long find_rs(const int *, size_t, int), find_zig(const int *, size_t, int);

int main(void)
{
    static int a[100];
    for (int n = 0; n <= 100; n++) {
        for (int i = 0; i < n; i++)
            a[i] = 3 * i;
        for (int key = -2; key < 3 * n + 3; key++) {
            long want = key >= 0 && key % 3 == 0 && key / 3 < n ? key / 3 : -1;
            CHECK_SAME(ref_find(a, (size_t)n, key), want, key);
            CHECK_SAME(find(a, (size_t)n, key), want, key);
            CHECK_SAME(find_rs(a, (size_t)n, key), want, key);
            CHECK_SAME(find_zig(a, (size_t)n, key), want, key);
            if (n > 0 && key >= 0) /* the inputs for which it works */
                CHECK_SAME(find_broken(a, (size_t)n, key), want, key);
        }
    }
    puts("ok");
}
