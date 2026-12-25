#include <stddef.h>

// ANCHOR: fits
/* Is the record inside of the message? The message ends at `end`. */
_Bool fits(const char *start, size_t len, const char *end)
{
    if (start + len < start) /* a huge length wraps around */
        return 0;
    return start + len <= end;
}
// ANCHOR_END: fits
