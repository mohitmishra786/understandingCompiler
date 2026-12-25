#include "check.h"
int total_c(const int *, int), letters_c(const int *, int);
int dyn_rs(const int *, size_t), letters_rs(const int *, size_t);

int main(void)
{
    int weight[100];
    for (int n = 0; n <= 100; n++) {
        int want = 0;
        for (int i = 0; i < n; i++) {
            weight[i] = random_below(100);
            want += weight[i] > 50 ? 190 : 110;
        }
        CHECK_SAME(total_c(weight, n), want, n);
        CHECK_SAME(letters_c(weight, n), want, n);
        CHECK_SAME(dyn_rs(weight, (size_t)n), want, n);
        CHECK_SAME(letters_rs(weight, (size_t)n), want, n);
    }
    puts("ok");
}
