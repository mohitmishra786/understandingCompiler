/* The energy of bodies that are visited in random order. */
#include "../common/bench.h"
#include "c/bodies.h"
enum { COUNT = 1 << 21 };
static struct body together[COUNT];
static float parts[8][COUNT];
static struct bodies apart = {parts[0], parts[1], parts[2], parts[3], parts[4], parts[5], parts[6], parts[7]};
static int in_order[COUNT], shuffled[COUNT];
static volatile float sink;

static void go_together(void *order) { sink = energy(together, order, COUNT); }
static void go_apart(void *order) { sink = energy_apart(&apart, order, COUNT); }

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < COUNT; i++) {
        float *f = (float *)&together[i];
        for (int k = 0; k < 8; k++)
            f[k] = parts[k][i] = (float)(i % 7 + k);
        in_order[i] = shuffled[i] = i;
    }
    for (int i = COUNT - 1; i > 0; i--) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        int k = (int)(state % (uint64_t)(i + 1)), old = shuffled[i];
        shuffled[i] = shuffled[k];
        shuffled[k] = old;
    }
    bench_header();
    bench("in order, together", go_together, in_order, COUNT);
    bench("in order, apart", go_apart, in_order, COUNT);
    bench("shuffled, together", go_together, shuffled, COUNT);
    bench("shuffled, apart", go_apart, shuffled, COUNT);
}
