#include "row.h"
#ifdef COPY /* put a copy of the body into each caller */
#define HOW inline __attribute__((always_inline))
#else
#define HOW __attribute__((noinline))
#endif

// ANCHOR: row
#define STEP(i) v[i] += v[i] >> 3 ^ v[(i + 1) % 16];
#define FOUR(i) STEP(i) STEP(i + 1) STEP(i + 2) STEP(i + 3)

static HOW void stir_row(uint32_t *v)
{
    FOUR(0) FOUR(4) FOUR(8) FOUR(12)
    FOUR(0) FOUR(4) FOUR(8) FOUR(12)
}
// ANCHOR_END: row

// ANCHOR: sites
/* 256 functions that differ in one number, each with a call. */
#define SITE(k) static void site_##k(uint32_t *v) { v[0] += 0x##k; stir_row(v); }
// ANCHOR_END: sites
#define NAME(k) site_##k,
#define ROW(M, h) M(h##0) M(h##1) M(h##2) M(h##3) M(h##4) M(h##5) M(h##6) M(h##7) \
                  M(h##8) M(h##9) M(h##a) M(h##b) M(h##c) M(h##d) M(h##e) M(h##f)
#define ALL(M) ROW(M, 0) ROW(M, 1) ROW(M, 2) ROW(M, 3) ROW(M, 4) ROW(M, 5) ROW(M, 6) ROW(M, 7) \
               ROW(M, 8) ROW(M, 9) ROW(M, a) ROW(M, b) ROW(M, c) ROW(M, d) ROW(M, e) ROW(M, f)
ALL(SITE)
work *const sites[SITES] = {ALL(NAME)};
