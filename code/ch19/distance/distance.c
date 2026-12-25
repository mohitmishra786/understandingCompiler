/* How long does a message take from one core to another? Two threads write one number in turns,
 * and each one waits for the other. */
#include "work.h"
#include <pthread.h>
#include <sched.h>
#include <stdatomic.h>
#include <unistd.h>
enum { TURNS = 200000, TIMES = 15 };
static _Alignas(128) atomic_int ball;
static int other;

static void stay_on(int cpu)
{
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    sched_setaffinity(0, sizeof set, &set);
}

// ANCHOR: play
/* Wait until the ball has my number, and send it back. */
static void play(int me)
{
    for (int i = me; i < 2 * TURNS; i += 2) {
        while (atomic_load_explicit(&ball, memory_order_acquire) != i)
            ;
        atomic_store_explicit(&ball, i + 1, memory_order_release);
    }
}
// ANCHOR_END: play

static void *second(void *arg)
{
    stay_on(other);
    play(1);
    return arg;
}

int main(void)
{
    int cpus = (int)sysconf(_SC_NPROCESSORS_ONLN);
    stay_on(0);
    for (other = 1; other < cpus; other++) {
        double ns[TIMES];
        for (int t = 0; t < TIMES; t++) {
            pthread_t thread;
            ball = 0;
            pthread_create(&thread, NULL, second, NULL);
            double start = now();
            play(0);
            pthread_join(thread, NULL);
            ns[t] = (now() - start) / (2 * TURNS);
        }
        printf("from 0 to %d: %6.1f ns\n", other, median(ns, TIMES));
    }
}
