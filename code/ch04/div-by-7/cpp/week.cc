#include <cstdint>

// ANCHOR: weeks
template <std::uint32_t N> static std::uint32_t whole(std::uint32_t x)
{
    return x / N;
}
// ANCHOR_END: weeks

extern "C" std::uint32_t weeks_cpp(std::uint32_t days)
{
    return whole<7>(days);
}
