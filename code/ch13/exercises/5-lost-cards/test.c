#include <pthread.h>
#include "check.h"
#include "deck.h"
enum { THREADS = 4, EACH = 100000 };
static struct card cards[THREADS][EACH];
static struct card *_Atomic top;

static void *play(void *mine)
{
    for (int i = 0; i < EACH; i++)
        lay(&top, (struct card *)mine + i);
    return NULL;
}

int main(void)
{
    pthread_t t[THREADS];
    long found = 0;
    for (int i = 0; i < THREADS; i++)
        pthread_create(&t[i], NULL, play, cards[i]);
    for (int i = 0; i < THREADS; i++)
        pthread_join(t[i], NULL);
    for (struct card *c = top; c; c = c->below)
        found++;
    CHECK_SAME(found, THREADS * EACH, 0);
    return 0;
}
