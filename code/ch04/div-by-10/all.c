/* Compare the two functions for every number of 32 bits. */
#include <stdint.h>
#include <stdio.h>
uint32_t tenth(uint32_t x), tenth_by_hand(uint32_t x);

int main(void)
{
    uint32_t quotient = 0, digit = 0;
    uint64_t wrong = 0;
    for (uint64_t x = 0; x < (uint64_t)1 << 32; x++) {
        wrong += tenth((uint32_t)x) != quotient;
        wrong += tenth_by_hand((uint32_t)x) != quotient;
        if (++digit == 10) { /* count along instead of dividing */
            digit = 0;
            quotient++;
        }
    }
    printf("4294967296 numbers, %llu wrong results\n", (unsigned long long)wrong);
}
