#include "check.h"
void twice(int *, int, int), twice_u(int *, unsigned, unsigned), twice_n(int *, size_t);

int main(void)
{
    for (int round = 0; round < 100000; round++) {
        int x[80], want[80], first = random_below(80), last = random_below(80);
        int by_size = round % 3 == 2;
        for (int i = 0; i < 80; i++) {
            x[i] = random_below(1000);
            int hit = by_size ? i < last : first <= i && i <= last;
            want[i] = hit ? 2 * x[i] : x[i];
        }
        if (by_size)
            twice_n(x, (size_t)last);
        else if (round % 3)
            twice(x, first, last);
        else
            twice_u(x, (unsigned)first, (unsigned)last);
        CHECK_BYTES(x, want, sizeof x, last);
    }
    puts("ok");
}
