#include <bit>
#include <cstdint>

// ANCHOR: ones
extern "C" int ones_cpp(std::uint32_t x)
{
    return std::popcount(x);
}
// ANCHOR_END: ones
