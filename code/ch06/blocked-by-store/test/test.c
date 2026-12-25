#include "check.h"
typedef void scale_fn(uint32_t *, long, const uint32_t *);
scale_fn scale, ref_scale, scale_promise, ref_scale_promise, scale_rs;
void invert(void *vector), *new_vector(const unsigned char *, long);
void read_and_free(void *vector, unsigned char *);

int main(void)
{
    uint32_t got[20], want[20];
    unsigned char bytes[20], old[20];
    scale_fn *others[] = {scale_promise, ref_scale_promise, scale_rs};
    for (int round = 0; round < 50000; round++) {
        long n = random_below(21), at = random_below(20);
        uint32_t k = random_u32();
        for (int i = 0; i < 20; i++)
            got[i] = want[i] = random_u32();
        /* Here the factor is one of the numbers. Only `scale` permits it. */
        scale(got, n, &got[at]);
        ref_scale(want, n, &want[at]);
        CHECK_BYTES(got, want, sizeof got, n);
        for (int j = 0; j < 3; j++) {
            others[j](got, n, &k);
            ref_scale(want, n, &k);
            CHECK_BYTES(got, want, sizeof got, n);
        }
        for (int i = 0; i < 20; i++)
            old[i] = bytes[i] = (unsigned char)random_u32();
        void *vector = new_vector(bytes, n);
        invert(vector);
        read_and_free(vector, bytes);
        for (int i = 0; i < 20; i++)
            CHECK_SAME(bytes[i], i < n ? 255 - old[i] : old[i], i);
    }
    puts("ok");
}
