#include <string.h>

// ANCHOR: copy
int copy_all(char *to, const char *from, size_t n)
{
    memcpy(to, from, n);
    if (!to)
        return -1;
    return 0;
}
// ANCHOR_END: copy

// ANCHOR: first
int copy_checked(char *to, const char *from, size_t n)
{
    if (!to)
        return -1;
    memcpy(to, from, n);
    return 0;
}
// ANCHOR_END: first
