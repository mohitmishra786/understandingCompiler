/* S + A - P: the symbol, plus the addend, minus the place. The -4 of a call is not a part of
 * the rule. It is the addend of a gap that stands at the very end of its instruction. The
 * compiler, which knows the instruction, writes the right addend, and the linker only adds. */
#include <stdint.h>

int32_t fill(uint64_t symbol, int64_t addend, uint64_t place)
{
    return (int32_t)(symbol + (uint64_t)addend - place);
}
