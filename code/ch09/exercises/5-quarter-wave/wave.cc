/* Exercise 5: a table with a quarter of a sine wave, from 0 to 90 degrees in
 * 64 steps, for a device without sin(). A value of 1 is stored as 10000.
 * The table is made in the compiler, but `sine` stops after the first term
 * of the series x - x^3/3! + x^5/5! - x^7/7! and so on. */
#include <array>

constexpr double sine(double x)
{
    return x;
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
