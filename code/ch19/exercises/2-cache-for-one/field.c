/* Exercise 2: a line such as `x = item.price` runs a million times. Nearly always the item has
 * the same kind as the last time. Each such line has a cache of its own, and always asks for the
 * same name. In the beginning the cache is empty: its kind is NULL.
 *
 * Search only if you have to. */
#include "field.h"

int field(struct cache *c, const struct kind *k, char name)
{
    (void)c;
    return search(k, name);
}
