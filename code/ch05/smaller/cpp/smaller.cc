#include <algorithm>

// ANCHOR: smaller
extern "C" int smaller_cpp(int a, int b)
{
    return std::min(a, b);
}
// ANCHOR_END: smaller
