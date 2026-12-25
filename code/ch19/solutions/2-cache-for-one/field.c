/* Two pointers are compared, and nearly always that is all. The common mistake is to forget to
 * write the new kind into the cache together with the position: then the cache is wrong as soon
 * as a second kind comes. */
#include "field.h"

int field(struct cache *c, const struct kind *k, char name)
{
    if (c->kind != k) {
        c->position = search(k, name);
        c->kind = k;
    }
    return c->position;
}
