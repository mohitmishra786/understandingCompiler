/* The target is a local array, so its address depends on everything that lies on the stack
 * before it. */
#include "../common/work.h"
void louder(float *to, const float *x, int n);
enum { N = 512, REPEAT = 2000, RUNS = 101 };
static _Alignas(64) float from[N];

int main(void)
{
    float to[N];
    double t[RUNS];
    for (int i = 0; i < N; i++)
        from[i] = (float)i;
    for (int r = 0; r < RUNS; r++) {
        double start = now();
        for (int k = 0; k < REPEAT; k++)
            louder(to, from, N);
        t[r] = (now() - start) / REPEAT;
    }
    printf("%5.1f ns, target %2d bytes into a line\n", median(t, RUNS), (int)((uintptr_t)to % 64));
}
