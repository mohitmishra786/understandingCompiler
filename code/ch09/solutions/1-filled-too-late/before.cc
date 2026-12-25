/* The function that fills the table returns it, and a constexpr variable
 * makes the compiler run it. The table is now a constant in the file. No
 * call has to ask for it, and two threads cannot fill it at the same time. */
#include <array>

constexpr std::array<int, 13> make()
{
    const int days[] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
    std::array<int, 13> before{};
    for (int m = 0; m < 12; m++)
        before[m + 1] = before[m] + days[m];
    return before;
}

static constexpr auto before = make();

extern "C" int days_before(int month)
{
    return before[month];
}
