// ANCHOR: jump
/* The program went `count` times from block `from` to block `to`. */
struct step { int from, to; long count; };
// ANCHOR_END: jump
struct layout { int order[8]; long jumps; };
long jumps(const int *order, int blocks, const struct step *s, int steps);
struct layout best_order(int blocks, const struct step *s, int steps);
