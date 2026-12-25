/* Two ways to compute a parity, alone and beside other work. */
#include "../common/bench.h"
uint8_t parity_table[65536];
int parity_by_table(uint32_t x);
int parity_by_folding(uint32_t x);

enum { INPUTS = 4096, ROUNDS = 20, OTHER = 1 << 20 };
static uint32_t inputs[INPUTS];
static uint8_t other[OTHER]; /* data that the rest of a program uses */
static volatile int sink;

struct job {
    int (*parity)(uint32_t);
    long between; /* bytes of other data that are read after each call */
};

// ANCHOR: work
static void work(void *arg)
{
    const struct job *job = arg;
    long at = 0;
    int odd = 0;
    for (int i = 0; i < INPUTS * ROUNDS; i++) {
        odd ^= job->parity(inputs[i % INPUTS]);
        for (long k = 0; k < job->between; k += 64) {
            odd ^= other[at];
            at = (at + 64) & (OTHER - 1);
        }
    }
    sink = odd;
}
// ANCHOR_END: work

static void line(const char *name, int (*parity)(uint32_t), long between)
{
    struct job job = {parity, between};
    bench(name, work, &job, INPUTS * ROUNDS);
}

static int no_parity(uint32_t x)
{
    return (int)(x & 1);
}

int main(void)
{
    for (uint32_t i = 0; i < 65536; i++)
        parity_table[i] = (uint8_t)__builtin_parity(i);
    /* Without this loop the compiler knows that `other` holds only zeros, and
     * it deletes the reads in `work`. */
    for (int i = 0; i < OTHER; i++)
        other[i] = (uint8_t)(i >> 6);
    uint64_t state = 1;
    for (int i = 0; i < INPUTS; i++) {
        state = state * 6364136223846793005u + 1442695040888963407u;
        inputs[i] = (uint32_t)(state >> 32);
    }
    bench_header();
    line("table, alone", parity_by_table, 0);
    line("folding, alone", parity_by_folding, 0);
    line("table, other work", parity_by_table, 256);
    line("folding, other work", parity_by_folding, 256);
    line("other work only", no_parity, 256);
}
