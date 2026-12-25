#include <array>
constexpr auto make()
{
    std::array<unsigned, SIZE> t{};
    unsigned x = 1;
    for (unsigned &e : t)
        e = x = x * 1664525u + 1013904223u;
    return t;
}
extern constexpr std::array<unsigned, SIZE> table = make();
