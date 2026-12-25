/* 56 is 111000 in binary. Its three ones would need three shifts and two
 * additions. But a group of ones is the difference of two powers of two:
 * 111000 = 1000000 - 1000, and 56 = 64 - 8.
 *
 * One can also take 7 * 8, which is ((x << 3) - x) << 3.
 *
 * Common wrong answer: x << 5 + x << 4 without parentheses. In C the addition
 * comes before the shift. */
unsigned times_56(unsigned x)
{
    return (x << 6) - (x << 3);
}
