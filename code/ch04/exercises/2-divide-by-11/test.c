#include "check.h"
unsigned eleventh(uint8_t);

int main(void)
{
    for (int x = 0; x < 256; x++)
        CHECK_SAME(eleventh((uint8_t)x), x / 11, x);
    return 0;
}
