// ANCHOR: digits
unsigned digit_sum(unsigned n)
{
    if (n < 10)
        return n;
    return n % 10 + digit_sum(n / 10);
}
// ANCHOR_END: digits

// ANCHOR: helper
unsigned digit_sum_from(unsigned n, unsigned total)
{
    if (n < 10)
        return total + n;
    return digit_sum_from(n / 10, total + n % 10);
}
// ANCHOR_END: helper

// ANCHOR: digits_float
float weight(const float *x, int n)
{
    if (n == 0)
        return 0;
    return x[0] + weight(x + 1, n - 1);
}
// ANCHOR_END: digits_float
