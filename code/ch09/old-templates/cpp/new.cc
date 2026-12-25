#include <array>
#ifndef SIZE
#define SIZE 256
#endif

constexpr std::array<bool, SIZE> make_table()
{
    std::array<bool, SIZE> prime{};
    for (int n = 2; n < SIZE; n++) {
        prime[n] = true;
        for (int d = 2; d * d <= n; d++)
            if (n % d == 0)
                prime[n] = false;
    }
    return prime;
}

constexpr auto primes = make_table();
extern "C" bool prime_new(unsigned n) { return primes[n % SIZE]; }
