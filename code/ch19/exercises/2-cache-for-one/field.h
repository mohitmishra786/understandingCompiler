/* Each kind of object has its own list of fields. search looks for a name in the list and returns
 * the position. It is slow. */
struct kind { const char *names; };
int search(const struct kind *k, char name);
struct cache { const struct kind *kind; int position; };
int field(struct cache *c, const struct kind *k, char name);
