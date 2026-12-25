/* Exercise 4: 1*1 + 2*2 + 3*3 and so on, up to 3,000,000 times itself. The
 * compiler gives up before it reaches the end. Do not raise its limit. Find
 * a way with fewer steps, and keep the result a constant. */

constexpr unsigned long squares(unsigned long n)
{
    unsigned long total = 0;
    for (unsigned long i = 1; i <= n; i++)
        total += i * i;
    return total;
}

constexpr unsigned long small = squares(100);
constexpr unsigned long large = squares(3000000);

extern "C" unsigned long small_sum() { return small; }
extern "C" unsigned long large_sum() { return large; }
