/* Let two functions meet many times. Each one runs in a thread of its own,
 * and before every meeting the two threads wait for each other. */
#ifndef PAIR_H
#define PAIR_H
#include <pthread.h>
#include <stdatomic.h>

enum { PAIR_CELLS = 64 }; /* meetings between two calls of `after` */
typedef void pair_side(int cell);

struct pair {
    int batches;
    pair_side *left, *right;
    void (*after)(void); /* looks at the results of all cells and clears them */
};

static struct { _Alignas(256) atomic_int count; } pair_here[2];

/* Go on when the other thread has come here as often as this one. */
static inline void pair_meet(int me)
{
    int mine = atomic_load(&pair_here[me].count) + 1;
    atomic_store(&pair_here[me].count, mine);
    while (atomic_load(&pair_here[1 - me].count) < mine)
        ;
}

static inline void pair_go(const struct pair *p, int me)
{
    for (int batch = 0; batch < p->batches; batch++) {
        for (int cell = 0; cell < PAIR_CELLS; cell++) {
            pair_meet(me);
            (me ? p->right : p->left)(cell);
        }
        pair_meet(me);
        if (me == 0)
            p->after();
    }
}

static inline void *pair_other(void *p)
{
    pair_go(p, 1);
    return NULL;
}

static inline void pair_run(struct pair p)
{
    pthread_t other;
    atomic_store(&pair_here[0].count, 0);
    atomic_store(&pair_here[1].count, 0);
    pthread_create(&other, NULL, pair_other, &p);
    pair_go(&p, 0);
    pthread_join(other, NULL);
}
#endif
