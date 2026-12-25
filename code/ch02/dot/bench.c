/* The time of dot for arrays of different lengths. */
#include "../common/bench.h"
float dot(const float *a, const float *b, long count);

static float a[2048], b[2048];
static volatile float sink; /* a store that the compiler has to keep */

struct job {
    long count, calls;
};

// ANCHOR: work
static void work(void *arg)
{
    const struct job *job = arg;
    for (long i = 0; i < job->calls; i++)
        sink = dot(a, b, job->count);
}
// ANCHOR_END: work

int main(void)
{
    for (int i = 0; i < 2048; i++) {
        a[i] = (float)(i % 7);
        b[i] = (float)(i % 5);
    }
    printf("per call:\n");
    bench_header();
    for (long count = 0; count <= 2048; count = count ? 2 * count : 8) {
        struct job job = {count, 4000000 / (count + 20)};
        char name[24];
        snprintf(name, sizeof name, "%ld elements", count);
        bench(name, work, &job, (double)job.calls);
    }
    printf("per element:\n");
    struct job job = {2048, 4000};
    bench("2048 elements", work, &job, 2048.0 * 4000);
}
