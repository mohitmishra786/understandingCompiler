#include "check.h"
#include "../c/wave.h"

int main(void)
{
    static int a[64 * 64], b[64 * 64], c[64 * 64];
    for (int n = 1; n <= 64; n = n < 9 ? n + 1 : 2 * n) {
        for (int i = 0; i < n * n; i++) {
            a[i] = random_below(256);
            b[i] = random_below(256) - 128;
        }
        CHECK_SAME(multiply(a, b, c, n), 3 * n - 2, n);
        for (int i = 0; i < n; i++)
            for (int j = 0; j < n; j++) {
                int sum = 0;
                for (int k = 0; k < n; k++)
                    sum += a[i * n + k] * b[k * n + j];
                CHECK_SAME(c[i * n + j], sum, i * n + j);
            }
    }
    puts("ok");
}
