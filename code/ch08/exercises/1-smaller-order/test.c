#include "check.h"
size_t order_size(void);
double order_check(uint8_t, uint64_t, uint16_t, double, uint8_t, uint32_t, uint16_t);

int main(void)
{
    CHECK_SAME(order_size(), 32, 0);
    CHECK_SAME(order_check(255, 4000000000u, 65535, 0.5, 200, 4000000001u, 65534) ==
               255 + 4000000000.0 + 65535 + 0.5 + 200 + 4000000001.0 + 65534, 1, 0);
    return 0;
}
