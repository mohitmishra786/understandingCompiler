#include <stdatomic.h>
#include "check.h"
void send_price(int *price, atomic_int *ready, int value);
unsigned long long clock_now(void);
void fill(int *to, long n, int x), fill_past(int *to, long n, int x);

int main(void)
{
    for (int i = 0; i < 9000; i++) {
        int price = 0, x = (int)check_input(i);
        atomic_int ready = 0;
        send_price(&price, &ready, x);
        CHECK_SAME(price, x, x);
        CHECK_SAME(ready, 1, x);
    }
    _Alignas(16) int a[256], b[256];
    for (int n = 0; n <= 256; n += 4) {
        memset(a, 0, sizeof a);
        memset(b, 0, sizeof b);
        fill(a, n, 7 - n);
        fill_past(b, n, 7 - n);
        CHECK_BYTES(b, a, sizeof a, n);
        CHECK_SAME(n ? a[n - 1] : 7, 7 - n, n);
    }
    CHECK_SAME(clock_now() != 0, 1, 0);
    puts("ok");
}
