#include <cstring>

// ANCHOR: dot
typedef float eight __attribute__((vector_size(32)));

extern "C" float dot_cpp(const float *a, const float *b, long n)
{
    eight sums = {};
    for (long i = 0; i + 8 <= n; i += 8) {
        eight x, y;
        std::memcpy(&x, a + i, sizeof x);
        std::memcpy(&y, b + i, sizeof y);
        sums += x * y;
    }
    float total = 0;
    for (int k = 0; k < 8; k++)
        total += sums[k];
    return total;
}
// ANCHOR_END: dot
