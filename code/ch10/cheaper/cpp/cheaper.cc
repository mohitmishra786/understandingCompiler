#include <algorithm>

// ANCHOR: cheaper
extern "C" int cheaper_cpp(int a, int b)
{
    return std::min(a, b);
}
// ANCHOR_END: cheaper
