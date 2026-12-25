/* The time of one ticket: alone, and with other threads that draw as well. */
#include "../common/bench.h"
#include <pthread.h>
#include <stdatomic.h>
enum { COUNT = 200000 };
int next_ticket(void);
static atomic_bool stop;
static int plain_ticket;

__attribute__((noinline)) static int next_plain(void)
{
    __asm__ volatile("" : : : "memory"); /* really load and store each time */
    return ++plain_ticket;
}

static void plain(void *p) { for (int i = 0; i < COUNT; i++) next_plain(); (void)p; }
static void atomic(void *p) { for (int i = 0; i < COUNT; i++) next_ticket(); (void)p; }

static void *crowd(void *p)
{
    while (!atomic_load_explicit(&stop, memory_order_relaxed))
        next_ticket();
    return p;
}

int main(void)
{
    pthread_t t[3];
    bench_header();
    bench("plain, 1 thread", plain, NULL, COUNT);
    bench("atomic, 1 thread", atomic, NULL, COUNT);
    pthread_create(&t[0], NULL, crowd, NULL);
    bench("atomic, 2 threads", atomic, NULL, COUNT);
    pthread_create(&t[1], NULL, crowd, NULL);
    pthread_create(&t[2], NULL, crowd, NULL);
    bench("atomic, 4 threads", atomic, NULL, COUNT);
    stop = 1;
    for (int i = 0; i < 3; i++)
        pthread_join(t[i], NULL);
}
