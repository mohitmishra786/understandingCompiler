/* The sum has a closed form: n (n + 1) (2n + 1) / 6. That is one step. The
 * product of the three factors stays below 2^64 for n = 3,000,000, which is
 * worth checking: 3e6 * 3e6 * 6e6 = 5.4e19 is too large. So divide before
 * the last multiplication. n (n + 1) is always even, and the sum is right
 * only if the 3 is taken out of a factor that contains it. */

constexpr unsigned long squares(unsigned long n)
{
    unsigned long half = n * (n + 1) / 2, odd = 2 * n + 1;
    return half % 3 == 0 ? half / 3 * odd : half * (odd / 3);
}

constexpr unsigned long small = squares(100);
constexpr unsigned long large = squares(3000000);

extern "C" unsigned long small_sum() { return small; }
extern "C" unsigned long large_sum() { return large; }
