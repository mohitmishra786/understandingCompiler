#include "reach.h"

// ANCHOR: mark
/* Section s is needed, and so is everything that it refers to. */
void mark(const struct link *link, int links, int s, bool *needed)
{
    if (needed[s])
        return;
    needed[s] = true;
    for (int i = 0; i < links; i++)
        if (link[i].from == s)
            mark(link, links, link[i].to, needed);
}
// ANCHOR_END: mark
