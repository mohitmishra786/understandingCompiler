#include "walk.h"

// ANCHOR: walk
const struct stop *walk(const struct stop *s, long steps)
{
    for (; steps > 0; steps--)
        s = s->next;
    return s;
}
// ANCHOR_END: walk
