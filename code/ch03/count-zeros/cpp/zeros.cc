#include <algorithm>
#include <span>

// ANCHOR: zeros
static long count_zeros(std::span<const int> values)
{
    return std::count(values.begin(), values.end(), 0);
}
// ANCHOR_END: zeros

extern "C" long count_zeros_cpp(const int *p, long n)
{
    return count_zeros({p, static_cast<std::size_t>(n)});
}
