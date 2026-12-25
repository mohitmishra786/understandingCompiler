/* The time of each of the first rounds. A round fills 1 MB that nobody has used before. */
#include "../common/work.h"
enum { BYTES = 1 << 20, ROUNDS = 1000 };

// ANCHOR: fill
__attribute__((noinline)) static void fill(unsigned char *page, int n)
{
    for (int i = 0; i < n; i++)
        page[i] = (unsigned char)i;
}
// ANCHOR_END: fill

int main(void)
{
    static double t[ROUNDS];
    unsigned char *page = malloc(BYTES);
    for (int i = 0; i < ROUNDS; i++) {
        double start = now();
        fill(page, BYTES);
        t[i] = now() - start;
    }
    for (int i = 0; i < 6; i++)
        printf("round %d %10.0f ns\n", i + 1, t[i]);
    printf("median  %10.0f ns\n", median(t, ROUNDS));
    double sum = 0;
    for (int i = 0; i < ROUNDS; i++)
        sum += t[i];
    printf("mean of the first 10 %10.0f ns, of all %.0f ns\n",
           (t[0] + t[1] + t[2] + t[3] + t[4] + t[5] + t[6] + t[7] + t[8] + t[9]) / 10, sum / ROUNDS);
    free(page);
}
