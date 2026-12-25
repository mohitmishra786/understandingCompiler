#include <pthread.h>
#include "check.h"
enum { THREADS = 8 };
int square(int), easy_square(int), tables_built(void);

static void *ask(void *p)
{
    for (int i = 0; i < 100; i++) {
        CHECK_SAME(square(i), i * i, i);
        CHECK_SAME(easy_square(i), i * i, i);
    }
    return p;
}

int main(void)
{
    pthread_t t[THREADS];
    for (int i = 0; i < THREADS; i++)
        pthread_create(&t[i], NULL, ask, NULL);
    for (int i = 0; i < THREADS; i++)
        pthread_join(t[i], NULL);
    CHECK_SAME(tables_built(), 2, 0);
    puts("ok");
}
