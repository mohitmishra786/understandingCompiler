#include <stdint.h>
#include <string.h>

// ANCHOR: x86
/* Fill the gap at address `place`. The call should go to `target`. */
void patch_x86(unsigned char *gap, uint64_t place, uint64_t target)
{
    int32_t distance = (int32_t)(target - 4 - place);
    memcpy(gap, &distance, 4);
}
// ANCHOR_END: x86

// ANCHOR: arm
/* A call on Arm64 is one word. Its last 26 bits count words. */
uint32_t patch_arm(uint32_t call, uint64_t place, uint64_t target)
{
    uint64_t words = (target - place) / 4;
    return (call & 0xfc000000) | (words & 0x03ffffff);
}
// ANCHOR_END: arm
