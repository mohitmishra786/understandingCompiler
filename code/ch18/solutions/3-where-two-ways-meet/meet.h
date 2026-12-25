#include <stdbool.h>
enum { BLOCKS = 8 };
struct block {
    int from[2], ways; /* the blocks that lead here, and how many (0, 1 or 2) */
    bool sets;         /* does this block set the variable? */
};
void meet(const struct block *b, int blocks, bool *phi);
