#include "check.h"
struct call { int size, change; };
int learn(const struct call *c, int n);

int main(void)
{
    for (int t = 0; t < 3000; t++) {
        struct call c[60];
        int n = random_below(61), best = 0, shift = random_below(80);
        for (int i = 0; i < n; i++) {
            c[i].size = 1 + random_below(100);
            c[i].change = c[i].size - shift + random_below(41) - 20;
        }
        long least = 0;
        for (int limit = 1; limit <= 100; limit++) {
            long sum = 0;
            for (int i = 0; i < n; i++)
                sum += c[i].size <= limit ? c[i].change : 0;
            if (sum < least)
                least = sum, best = limit;
        }
        CHECK_SAME(learn(c, n), best, t);
    }
    puts("ok");
}
