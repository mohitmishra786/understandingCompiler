#include <stdlib.h>
#include "digits.h"

// ANCHOR: digits
long number(const char *text)
{
    long value = 0;
    for (; *text; text++) {
        if (*text < '0' || *text > '9')
            return refuse(text);
        value = value * 10 + (*text - '0');
    }
    return value;
}
// ANCHOR_END: digits

// ANCHOR: hint
long number_hint(const char *text)
{
    long value = 0;
    for (; *text; text++) {
        if (__builtin_expect(*text < '0' || *text > '9', 0))
            return refuse(text);
        value = value * 10 + (*text - '0');
    }
    return value;
}
// ANCHOR_END: hint
