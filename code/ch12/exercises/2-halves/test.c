#include "check.h"
void exchange(uint32_t *, int);

int main(void)
{
    for (int n = 0; n < 50; n++) {
        uint32_t x[50], want[50];
        for (int i = 0; i < 50; i++) {
            x[i] = random_u32();
            want[i] = i < n ? (x[i] % 65536) * 65536 + x[i] / 65536 : x[i];
        }
        exchange(x, n);
        CHECK_BYTES(x, want, sizeof x, n);
    }
    return 0;
}
