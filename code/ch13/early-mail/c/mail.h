#include <stdatomic.h>

struct mail { /* each field has a cache line of its own */
    _Alignas(64) atomic_int price;
    _Alignas(64) atomic_int ready;
};
void put(struct mail *, int price), put_release(struct mail *, int price);
int look(struct mail *), look_acquire(struct mail *);
