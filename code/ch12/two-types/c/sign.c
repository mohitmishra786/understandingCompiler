#include <stdint.h>
#include <string.h>

// ANCHOR: sign
_Bool below_zero(float x)
{
    uint32_t bits;
    memcpy(&bits, &x, sizeof bits);
    return bits >> 31;
}
// ANCHOR_END: sign
