// ANCHOR: stop
struct stop {
    const struct stop *next;
    char rest[56]; /* so that a stop has 64 bytes */
};
// ANCHOR_END: stop
const struct stop *walk(const struct stop *s, long steps);
