/* Divide 100 by the first divisors with both versions. */
#include <stdint.h>
#include <stdio.h>
struct divider { uint32_t multiplier; int shift; };
struct divider make_divider(uint32_t divisor);
uint32_t divide(uint32_t x, struct divider d), divide_fixed(uint32_t x, struct divider d);

int main(void)
{
    puts("divisor  multiplier  shift  100 / divisor  broken  fixed");
    for (uint32_t divisor = 2; divisor <= 12; divisor++) {
        struct divider d = make_divider(divisor);
        printf("%7u %11u %6d %14u %7u %6u\n", divisor, d.multiplier, d.shift, 100 / divisor, divide(100, d),
               divide_fixed(100, d));
    }
}
