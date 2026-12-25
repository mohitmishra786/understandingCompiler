#include <stdint.h>

// ANCHOR: sign
_Bool below_zero(float x)
{
    return *(uint32_t *)&x >> 31;
}
// ANCHOR_END: sign
