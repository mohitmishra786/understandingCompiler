#include "check.h"
void scale(uint32_t *, long, const uint32_t *);

int main(void)
{
    uint32_t got[20], want[20];
    for (int i = 0; i < 100000; i++) {
        long n = random_below(20), at = random_below(20);
        for (int j = 0; j < 20; j++)
            got[j] = want[j] = random_u32();
        for (long j = 0; j < n; j++)
            want[j] *= want[at];
        scale(got, n, &got[at]);
        CHECK_BYTES(got, want, sizeof got, n * 100 + at);
    }
    return 0;
}
