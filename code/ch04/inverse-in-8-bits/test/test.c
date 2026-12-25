#include "check.h"
unsigned seventh(uint8_t), divided(uint8_t);

int main(void)
{
    for (int x = 0; x < 256; x++) {
        int count = 0; /* how often 7 fits into x */
        for (int rest = x; rest >= 7; rest -= 7)
            count++;
        CHECK_SAME(seventh((uint8_t)x), count, x);
        CHECK_SAME(divided((uint8_t)x), count, x);
    }
    puts("ok");
}
