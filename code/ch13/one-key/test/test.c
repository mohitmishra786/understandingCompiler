#include <pthread.h>
#include <stdatomic.h>
#include "check.h"
enum { THREADS = 3, EACH = 20000 };
void take_key(atomic_int *), give_back(atomic_int *);
void take_key_zig(atomic_int *), give_back_zig(atomic_int *);
static atomic_int key;
static int account[2]; /* plain numbers: the key protects them */

static void *move(void *p)
{
    for (int i = 0; i < EACH; i++) {
        i % 2 ? take_key(&key) : take_key_zig(&key);
        CHECK_SAME(account[0] + account[1], 0, i);
        account[0]--, account[1]++;
        i % 2 ? give_back_zig(&key) : give_back(&key);
    }
    return p;
}

int main(void)
{
    pthread_t t[THREADS];
    for (int i = 0; i < THREADS; i++)
        pthread_create(&t[i], NULL, move, NULL);
    for (int i = 0; i < THREADS; i++)
        pthread_join(t[i], NULL);
    CHECK_SAME(account[1], THREADS * EACH, 0);
    puts("ok");
}
