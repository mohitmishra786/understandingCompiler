/* Two kinds of work for the examples that measure: a chain of `n` additions and
 * multiplications, and a walk of `n` steps through 16 MB. And a clock in nanoseconds. */
#ifndef WORK_H
#define WORK_H
#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static inline double now(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (double)t.tv_sec * 1e9 + (double)t.tv_nsec;
}

// ANCHOR: steps
static volatile unsigned sink = 1;

__attribute__((noinline, unused)) static void steps(int n)
{
    unsigned x = sink;
    for (int i = 0; i < n; i++)
        x = x * 1664525 + 1013904223;
    sink = x;
}
// ANCHOR_END: steps

// ANCHOR: walk
/* Each line of memory names the next one, in one long circle. */
enum { LINES = 1 << 18 };
static struct line { unsigned next, unused[15]; } *map;

__attribute__((noinline, unused)) static void walk(int n)
{
    unsigned x = sink % LINES;
    for (int i = 0; i < n; i++)
        x = map[x].next;
    sink = x;
}
// ANCHOR_END: walk

static inline void draw_map(void)
{
    map = aligned_alloc(64, LINES * sizeof *map);
    for (unsigned i = 0; i < LINES; i++)
        map[i] = (struct line){.next = i};
    for (unsigned i = LINES - 1; i > 0; i--) { /* exchange with an earlier one: one circle */
        unsigned other = (unsigned)random() % i, old = map[i].next;
        map[i].next = map[other].next;
        map[other].next = old;
    }
}

// ANCHOR: once
/* Nanoseconds for one call. */
static inline double once(void (*work)(int), int n)
{
    double start = now();
    work(n);
    return now() - start;
}
// ANCHOR_END: once

static inline int by_size(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

/* The median of n numbers. It sorts a copy. */
static inline double median(const double *x, int n)
{
    static double sorted[100000];
    memcpy(sorted, x, (size_t)n * sizeof *x);
    qsort(sorted, (size_t)n, sizeof *sorted, by_size);
    return n % 2 ? sorted[n / 2] : (sorted[n / 2 - 1] + sorted[n / 2]) / 2;
}
#endif
