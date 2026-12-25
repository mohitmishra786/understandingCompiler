#include <stdatomic.h>

// ANCHOR: stores
void store_relaxed(atomic_int *to, int x) { atomic_store_explicit(to, x, memory_order_relaxed); }
void store_release(atomic_int *to, int x) { atomic_store_explicit(to, x, memory_order_release); }
void store_seq_cst(atomic_int *to, int x) { atomic_store_explicit(to, x, memory_order_seq_cst); }
// ANCHOR_END: stores

// ANCHOR: loads
int load_relaxed(atomic_int *at) { return atomic_load_explicit(at, memory_order_relaxed); }
int load_acquire(atomic_int *at) { return atomic_load_explicit(at, memory_order_acquire); }
int load_seq_cst(atomic_int *at) { return atomic_load_explicit(at, memory_order_seq_cst); }
// ANCHOR_END: loads

/* Its name promises less than acquire, and compilers make the same of it. */
int load_consume(atomic_int *at) { return atomic_load_explicit(at, memory_order_consume); }
