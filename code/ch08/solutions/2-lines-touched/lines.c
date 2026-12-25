/* The number of a line is the address divided by 64. The object touches the
 * line of its first byte, the line of its last byte, and all between them.
 * The last byte is at address + size - 1. An object without bytes has none,
 * so it needs a case of its own.
 *
 * A common wrong answer uses address + size as the last byte. Then an object
 * that ends exactly at the end of a line counts one line too many. */
#include <stdint.h>

uint64_t lines_touched(uint64_t address, uint64_t size)
{
    if (size == 0)
        return 0;
    return (address + size - 1) / 64 - address / 64 + 1;
}
