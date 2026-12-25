#include <numeric>

// ANCHOR: dot
extern "C" float dot_cpp(const float *a, const float *b, long count)
{
    return std::inner_product(a, a + count, b, 0.0f);
}
// ANCHOR_END: dot
