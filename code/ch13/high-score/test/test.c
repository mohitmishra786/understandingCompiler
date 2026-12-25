#include <pthread.h>
#include <stdatomic.h>
#include "check.h"
enum { THREADS = 4, EACH = 5000 };
void note_cpp(atomic_int *, int), note_rs(atomic_int *, int);
static atomic_int best[2];

static void *play(void *p)
{
    int me = (int)(intptr_t)p, before[2] = {0};
    for (int i = 1; i <= EACH; i++) {
        int score = i * THREADS + me;
        note_cpp(&best[0], score);
        note_rs(&best[1], score);
        for (int k = 0; k < 2; k++) {
            int now = best[k];
            CHECK_SAME(now >= score && now >= before[k], 1, now);
            before[k] = now;
        }
    }
    return NULL;
}

int main(void)
{
    pthread_t t[THREADS];
    for (intptr_t i = 0; i < THREADS; i++)
        pthread_create(&t[i], NULL, play, (void *)i);
    for (int i = 0; i < THREADS; i++)
        pthread_join(t[i], NULL);
    for (int k = 0; k < 2; k++) {
        CHECK_SAME(best[k], EACH * THREADS + THREADS - 1, k);
        k ? note_rs(&best[k], -5) : note_cpp(&best[k], -5);
        CHECK_SAME(best[k], EACH * THREADS + THREADS - 1, k);
    }
    puts("ok");
}
