#include <stdbool.h>

// ANCHOR: port
struct port { bool full; unsigned value; };

/* Take the number out of the port, if there is one. */
static inline bool port_read(struct port *p, unsigned *to)
{
    if (!p->full)
        return false;
    p->full = false;
    *to = p->value;
    return true;
}
// ANCHOR_END: port

// ANCHOR: task
struct area {
    int state;
    unsigned width, height, result;
};
bool area_step(struct area *t, struct port *p);
// ANCHOR_END: task
