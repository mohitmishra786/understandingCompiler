/* Calls dot for perf stat and Cachegrind, which count a whole program. */
#include <stdio.h>
#include <stdlib.h>
float dot(const float *a, const float *b, long count);

int main(int argc, char **argv)
{
    static float a[2048], b[2048];
    long calls = argc > 1 ? atol(argv[1]) : 1;
    float sum = 0;
    for (int i = 0; i < 2048; i++)
        a[i] = b[i] = (float)(i % 5);
    for (long i = 0; i < calls; i++)
        sum += dot(a, b, 2048);
    printf("%g\n", sum);
}
