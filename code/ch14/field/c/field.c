#include "field.h"

// ANCHOR: field
/* The length of the first field. A comma ends it, except in quotes. */
long field_length(const char *text)
{
    long i = 0;
    for (int quoted = 0;; i++) {
        char c = text[i];
        if (c == '"')
            quoted = !quoted;
        else if (c == '\\' && text[i + 1])
            i++;
        else if ((c == ',' && !quoted) || c == '\n' || c == '\0')
            return i;
    }
}
// ANCHOR_END: field
