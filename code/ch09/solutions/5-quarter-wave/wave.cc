/* Each term is the one before, times -x*x / (k (k + 1)). Up to 90 degrees
 * seven terms are more than enough for four digits. The loop, the divisions
 * and the floats exist only in the compiler. The program has 130 bytes of
 * table and one load. */
#include <array>

constexpr double sine(double x)
{
    double term = x, total = x;
    for (int k = 2; k < 14; k += 2) {
        term *= -x * x / (k * (k + 1));
        total += term;
    }
    return total;
}

constexpr std::array<short, 65> make()
{
    std::array<short, 65> t{};
    for (int i = 0; i <= 64; i++)
        t[i] = (short)(10000 * sine(i * 1.5707963267948966 / 64) + 0.5);
    return t;
}

static constexpr auto wave = make();

extern "C" int quarter(int step) { return wave[step]; }
