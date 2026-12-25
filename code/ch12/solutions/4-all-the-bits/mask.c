#include <stdint.h>
/* With 64 bits there is room for the shift by 32, and the upper half is thrown
 * away at the end. An `if` for n = 32 is right as well.
 *
 * On x86-64 the shift by 32 is a shift by 0, because the processor looks at
 * the lowest five bits of the count. On Arm64 it is the same for registers of
 * 32 bits. But the compiler does not have to use that instruction, and with
 * a constant 32 it may compute something else. */
uint32_t mask(int n)
{
    return (uint32_t)(((uint64_t)1 << n) - 1);
}
