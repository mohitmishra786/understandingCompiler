#include <functional>
#include <numeric>

// ANCHOR: chain
extern "C" float growth_cpp(const float *factor, long n)
{
    return std::accumulate(factor, factor + n, 1.0f,
                           std::multiplies<>());
}
// ANCHOR_END: chain
