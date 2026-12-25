#include <bit>

extern "C" int left_on_cpp(unsigned long flags, unsigned long off)
{
    return std::popcount(flags & ~off);
}
