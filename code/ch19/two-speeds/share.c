/* Four threads share the same work. Two of them are three times as slow, as on a processor with
 * fast and economical cores. Usage: share PARTS|NEXT */
#include "work.h"
#include <pthread.h>
#include <stdatomic.h>
enum { THREADS = 4, PIECES = 240, STEPS = 200000 };
static const int slowness[THREADS] = {1, 1, 3, 3};
static double done[THREADS];

static void piece(int me)
{
    steps(STEPS * slowness[me]);
}

// ANCHOR: parts
/* Everybody gets a quarter. */
static void parts(int me)
{
    for (int i = 0; i < PIECES / THREADS; i++)
        piece(me);
}
// ANCHOR_END: parts

// ANCHOR: next
/* Whoever is ready takes the next piece. */
static atomic_int next;

static void take_next(int me)
{
    while (atomic_fetch_add(&next, 1) < PIECES)
        piece(me);
}
// ANCHOR_END: next

static void (*way)(int me);

static void *run(void *arg)
{
    int me = (int)(intptr_t)arg;
    double start = now();
    way(me);
    done[me] = (now() - start) / 1e6;
    return NULL;
}

int main(int argc, char **argv)
{
    pthread_t thread[THREADS];
    way = argc > 1 && strcmp(argv[1], "next") == 0 ? take_next : parts;
    double start = now();
    for (int i = 0; i < THREADS; i++)
        pthread_create(&thread[i], NULL, run, (void *)(intptr_t)i);
    for (int i = 0; i < THREADS; i++)
        pthread_join(thread[i], NULL);
    double all = (now() - start) / 1e6;
    printf("%-6s", argc > 1 ? argv[1] : "parts");
    for (int i = 0; i < THREADS; i++)
        printf(" %6.0f", done[i]);
    printf("   all %6.0f ms\n", all);
}
