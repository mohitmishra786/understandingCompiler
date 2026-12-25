/* Compare an optimized function with a plain reference. The test build
 * compiles each C source twice: with the flags under test, and at -O0 with
 * every function renamed to ref_<name>. A test calls both. */
#ifndef CHECK_H
#define CHECK_H
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uint64_t check_state = 0x9E3779B97F4A7C15u;

static inline uint64_t random_u64(void) /* xorshift64*, fixed seed */
{
    check_state ^= check_state >> 12;
    check_state ^= check_state << 25;
    check_state ^= check_state >> 27;
    return check_state * 0x2545F4914F6CDD1Du;
}

static inline uint32_t random_u32(void)
{
    return (uint32_t)(random_u64() >> 32);
}

static const uint32_t check_edges[] = {
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 14, 15, 16, 17, 31, 32, 33, 63, 64,
    0x7F, 0x80, 0xFF, 0x100, 0x7FFF, 0x8000, 0xFFFF, 0x10000, 0x3FFFFFFF,
    0x40000000, 0x7FFFFFFE, 0x7FFFFFFF, 0x80000000, 0x80000001, 0xFFFFFFF0,
    0xFFFFFFF8, 0xFFFFFFF9, 0xFFFFFFFE, 0xFFFFFFFF};
enum { CHECK_EDGES = sizeof check_edges / sizeof *check_edges, CHECK_RANDOM = 1000000 };

/* Test input number i: the edge cases first, then random values. */
static inline uint32_t check_input(int i)
{
    return i < CHECK_EDGES ? check_edges[i] : random_u32();
}

/* A number from 0 to limit - 1. */
static inline int random_below(int limit)
{
    return (int)(random_u32() % (uint32_t)limit);
}

#define CHECK_SAME(got, want, input)                                          \
    do {                                                                      \
        long long g_ = (long long)(got), w_ = (long long)(want);              \
        if (g_ != w_) {                                                       \
            printf("%s:%d: input %lld: got %lld, expected %lld\n", __FILE__,  \
                   __LINE__, (long long)(input), g_, w_);                     \
            exit(1);                                                          \
        }                                                                     \
    } while (0)

/* The same bytes. Use it for arrays, structs and floating-point results. */
#define CHECK_BYTES(got, want, size, input)                                   \
    do {                                                                      \
        if (memcmp((got), (want), (size)) != 0) {                             \
            printf("%s:%d: input %lld: results differ\n", __FILE__, __LINE__, \
                   (long long)(input));                                       \
            exit(1);                                                          \
        }                                                                     \
    } while (0)
#endif
