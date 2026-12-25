#include <bit>
#include <cstdint>

// ANCHOR: sign
static bool below_zero(float x)
{
    return std::bit_cast<std::uint32_t>(x) >> 31;
}
// ANCHOR_END: sign

extern "C" bool below_zero_cpp(float x) { return below_zero(x); }
