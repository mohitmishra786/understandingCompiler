/* 4000 dependent steps cannot take less than 4000 cycles, and no processor
 * runs at more than 8 GHz. So each call takes at least 500 ns. */
#include "check.h"
double time_of_checksum(const unsigned *, long, long);

int main(void)
{
    static unsigned data[4000];
    for (int i = 0; i < 4000; i++)
        data[i] = random_u32();
    for (long calls = 100; calls <= 10000; calls *= 10) {
        double each = time_of_checksum(data, 4000, calls) / (double)calls;
        if (each < 500) {
            printf("%ld calls: %.1f ns for each, which is impossible\n", calls, each);
            return 1;
        }
    }
    return 0;
}
