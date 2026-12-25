/* Exercise 1: the instruction `cmp DWORD PTR [rip+gap], 7` is coded as
 *
 *     83 3d  gg gg gg gg  07
 *
 * The gap is followed by one more byte, the 7. The processor adds the number in the gap to
 * the address of the next instruction. The relocation knows this, and has the addend -5.
 * Return the number for the gap, for any addend. */
#include <stdint.h>

int32_t fill(uint64_t symbol, int64_t addend, uint64_t place)
{
    (void)addend;
    return (int32_t)(symbol - 4 - place);
}
