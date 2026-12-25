/* The product of 2400 numbers with 1 to 16 chains. 48 is a multiple of each
 * number of chains, and 2400 is a multiple of 96. */
#include "../common/bench.h"
enum { COUNT = 2400, REPEAT = 100 };
static float x[COUNT];
static volatile float sink;

#define DO1(M) M(0)
#define DO2(M) DO1(M) M(1)
#define DO4(M) DO2(M) M(2) M(3)
#define DO6(M) DO4(M) M(4) M(5)
#define DO8(M) DO6(M) M(6) M(7)
#define DO12(M) DO8(M) M(8) M(9) M(10) M(11)
#define DO16(M) DO12(M) M(12) M(13) M(14) M(15)
#define START(k) float t##k = 1;
#define STEP(k) t##k *= x[i + k];
#define JOIN(k) total *= t##k;
#define CHAINS(N)                                                              \
    static void chains_##N(void *unused)                                       \
    {                                                                          \
        (void)unused;                                                          \
        for (int r = 0; r < REPEAT; r++) {                                     \
            DO##N(START) float total = 1;                                      \
            for (long i = 0; i < COUNT; i += N) {                              \
                DO##N(STEP)                                                    \
            }                                                                  \
            DO##N(JOIN) sink = total;                                          \
        }                                                                      \
    }
CHAINS(1) CHAINS(2) CHAINS(4) CHAINS(6) CHAINS(8) CHAINS(12) CHAINS(16)

int main(void)
{
    /* Every chain has to stay near 1. A product that shrinks towards 0 reaches
     * numbers for which some processors need more than 100 cycles each. */
    for (int i = 0; i < COUNT; i++)
        x[i] = i / 48 % 2 ? 1.25f : 0.8f;
    bench_header();
    bench("1 chain", chains_1, 0, (double)COUNT * REPEAT);
    bench("2 chains", chains_2, 0, (double)COUNT * REPEAT);
    bench("4 chains", chains_4, 0, (double)COUNT * REPEAT);
    bench("6 chains", chains_6, 0, (double)COUNT * REPEAT);
    bench("8 chains", chains_8, 0, (double)COUNT * REPEAT);
    bench("12 chains", chains_12, 0, (double)COUNT * REPEAT);
    bench("16 chains", chains_16, 0, (double)COUNT * REPEAT);
}
