/* What does a recipe of 16 steps cost, step by step and as machine code? And what does it cost
 * to make the machine code? */
#include "../common/bench.h"
#include "c/recipe.h"
#include <sys/mman.h>
enum { CALLS = 100000, STEPS = 16 };
static struct step s[STEPS];
static recipe *made;
static unsigned char *code;
static volatile unsigned long sink;

static void slow(void *arg)
{
    (void)arg;
    unsigned long x = sink;
    for (int i = 0; i < CALLS; i++)
        x = interpret(s, STEPS, x);
    sink = x;
}

static void fast(void *arg)
{
    (void)arg;
    unsigned long x = sink;
    for (int i = 0; i < CALLS; i++)
        x = made(x);
    sink = x;
}

static void make(void *arg)
{
    (void)arg;
    for (int i = 0; i < 100; i++) {
        unsigned char *memory = room();
        sink = allow(memory, translate(s, STEPS, memory))(1);
        munmap(memory, ROOM);
    }
}

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < STEPS; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        s[i] = (struct step){"+-*"[state >> 40 & 1 ? 2 : state >> 41 & 1], (int)(state >> 50 & 255) + 3};
    }
    code = room();
    made = allow(code, translate(s, STEPS, code));
    bench_header();
    bench("step by step", slow, NULL, CALLS);
    bench("machine code", fast, NULL, CALLS);
    bench("making it", make, NULL, 100);
}
