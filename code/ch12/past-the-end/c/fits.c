#include <stddef.h>

// ANCHOR: fits
_Bool fits(const char *start, size_t len, const char *end)
{
    return len <= (size_t)(end - start);
}
// ANCHOR_END: fits
