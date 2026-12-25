#include <bit>
#include <cstdint>

// ANCHOR: turn
template <class T>
T from_file(T x) /* numbers in the file start with the highest byte */
{
    if constexpr (std::endian::native == std::endian::big)
        return x;
    else if constexpr (sizeof(T) == 1)
        return x;
    else {
        static_assert(sizeof(T) == 4, "only 1 and 4 bytes");
        return __builtin_bswap32(x);
    }
}

extern "C" uint32_t word_cpp(uint32_t x) { return from_file(x); }
extern "C" uint8_t byte_cpp(uint8_t x) { return from_file(x); }
// ANCHOR_END: turn
