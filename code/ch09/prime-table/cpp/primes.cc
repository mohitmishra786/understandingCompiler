#include <array>

// ANCHOR: table
constexpr std::array<bool, 256> make_table()
{
    std::array<bool, 256> prime{};
    for (int n = 2; n < 256; n++) {
        prime[n] = true;
        for (int d = 2; d * d <= n; d++)
            if (n % d == 0)
                prime[n] = false;
    }
    return prime;
}

constexpr auto primes = make_table();
extern "C" bool prime_cpp(unsigned char n) { return primes[n]; }
// ANCHOR_END: table
