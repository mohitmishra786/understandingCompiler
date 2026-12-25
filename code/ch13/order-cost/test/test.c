#include <stdatomic.h>
#include "check.h"
typedef void store(atomic_int *, int);
typedef int load(atomic_int *);
store store_relaxed, store_release, store_seq_cst;
load load_relaxed, load_acquire, load_seq_cst;

int main(void)
{
    store *const stores[] = {store_relaxed, store_release, store_seq_cst};
    load *const loads[] = {load_relaxed, load_acquire, load_seq_cst};
    for (int i = 0; i < 9000; i++) {
        atomic_int at = 0;
        int x = (int)check_input(i);
        stores[i % 3](&at, x);
        CHECK_SAME(loads[i / 3 % 3](&at), x, x);
    }
    puts("ok");
}
