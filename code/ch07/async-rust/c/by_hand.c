#include "by_hand.h"

// ANCHOR: step
bool area_step(struct area *t, struct port *p)
{
    switch (t->state) {
    case 0:
        if (!port_read(p, &t->width))
            return false;
        t->state = 1; /* fall through */
    case 1:
        if (!port_read(p, &t->height))
            return false;
        t->result = t->width * t->height;
        t->state = 2;
    }
    return true;
}
// ANCHOR_END: step
