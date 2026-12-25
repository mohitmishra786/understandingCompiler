constexpr long count(long n)
{
    long total = 0;
    for (long i = 0; i < n; i++)
        total += i & 1;
    return total;
}
constexpr long few = count(100000);
constexpr long many = count(100000000);
