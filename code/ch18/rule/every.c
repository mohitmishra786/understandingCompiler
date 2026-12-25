/* Is x * 2 / 2 the same as x? Try every number of 8 bits, with a product that keeps the
 * lowest 8 bits, as the processor does it. */
#include <stdint.h>
#include <stdio.h>

int main(void)
{
    int wrong = 0;
    for (int x = -128; x < 128; x++) {
        int8_t twice = (int8_t)(uint8_t)(x * 2);
        wrong += twice / 2 != x;
    }
    printf("%d of 256 are wrong\n", wrong);
}
