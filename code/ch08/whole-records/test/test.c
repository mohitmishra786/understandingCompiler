#include "check.h"
#include "../c/bodies.h"
float ref_energy(const struct body *, const int *, long), ref_energy_apart(const struct bodies *, const int *, long);
float heaviest_zig(const struct body *, size_t);

int main(void)
{
    static struct body b[64];
    static float parts[8][64];
    struct bodies apart = {parts[0], parts[1], parts[2], parts[3], parts[4], parts[5], parts[6], parts[7]};
    for (int round = 0; round < 5000; round++) {
        int order[64], n = random_below(65);
        float most = 0;
        for (int i = 0; i < 64; i++) {
            float *f = (float *)&b[i];
            for (int k = 0; k < 8; k++) /* small whole numbers, so every sum is exact */
                f[k] = parts[k][i] = (float)random_below(20);
            order[i] = random_below(64);
        }
        for (int i = 0; i < n; i++)
            most = b[i].mass > most ? b[i].mass : most;
        float want = ref_energy(b, order, n);
        CHECK_SAME(energy(b, order, n) == want, 1, n);
        CHECK_SAME(energy_apart(&apart, order, n) == want, 1, n);
        CHECK_SAME(ref_energy_apart(&apart, order, n) == want, 1, n);
        CHECK_SAME(heaviest_zig(b, (size_t)n) == most, 1, n);
    }
    puts("ok");
}
