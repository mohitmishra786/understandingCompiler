#include <pthread.h>
#include <stdatomic.h>
#include "check.h"
enum { THREADS = 4, EACH = 200000 };
void pay_in(atomic_long *, long);
static atomic_long account;

static void *pay(void *p)
{
    for (int i = 0; i < EACH; i++)
        pay_in(&account, 5);
    return p;
}

int main(void)
{
    pthread_t t[THREADS];
    for (int i = 0; i < THREADS; i++)
        pthread_create(&t[i], NULL, pay, NULL);
    for (int i = 0; i < THREADS; i++)
        pthread_join(t[i], NULL);
    CHECK_SAME(account, 5L * THREADS * EACH, 0);
    return 0;
}
