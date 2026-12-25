/* One thread writes a price and says that it is ready. */
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>

// ANCHOR: mail
#ifndef ORDER
#define ORDER memory_order_relaxed
#endif
static int price; /* a plain number */
static atomic_int ready;

static void *writer(void *p)
{
    price = 500;
    atomic_store_explicit(&ready, 1, ORDER);
    return p;
}

static int reader(void)
{
    while (!atomic_load_explicit(&ready, memory_order_acquire))
        ;
    return price;
}
// ANCHOR_END: mail

int main(void)
{
    pthread_t t;
    pthread_create(&t, NULL, writer, NULL);
    printf("%d\n", reader());
    pthread_join(t, NULL);
}
