#include <array>
#include <utility>
#ifndef SIZE
#define SIZE 256
#define ROOT 15 /* the largest number whose square is below SIZE */
#endif

// ANCHOR: old
template <int N, int D> struct has_divisor {
    static constexpr bool value =
        (D < N && N % D == 0) || has_divisor<N, D - 1>::value;
};

template <int N> struct has_divisor<N, 1> {
    static constexpr bool value = false;
};
// ANCHOR_END: old

// ANCHOR: row
template <int... N>
constexpr std::array<bool, SIZE> row(std::integer_sequence<int, N...>)
{
    return {(N > 1 && !has_divisor<N, ROOT>::value)...};
}

constexpr auto primes = row(std::make_integer_sequence<int, SIZE>());
extern "C" bool prime_old(unsigned n) { return primes[n % SIZE]; }
// ANCHOR_END: row
