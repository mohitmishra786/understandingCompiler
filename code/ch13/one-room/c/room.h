#include <stdatomic.h>
#include <stdbool.h>

// ANCHOR: room
struct room { /* each mark has a cache line of its own */
    _Alignas(64) atomic_int left;
    _Alignas(64) atomic_int right;
};
// ANCHOR_END: room
bool left_enters(struct room *), right_enters(struct room *);
bool left_enters_ra(struct room *), right_enters_ra(struct room *);
bool left_enters_sc(struct room *), right_enters_sc(struct room *);
