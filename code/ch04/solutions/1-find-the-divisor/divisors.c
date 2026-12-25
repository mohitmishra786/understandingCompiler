/* first: the multiplier is 2863311531. The upper half of the product is taken
 * and shifted by 3 more, or the whole product by 35. 2^35 / 2863311531 is
 * 11.99999999, so the divisor is 12.
 *
 * second: the multiplier is 1374389535 and the shift is 35 as well.
 * 2^35 / 1374389535 is 24.99999999, so the divisor is 25. The rest of the
 * listing adds 1 for negative numbers.
 *
 * Common wrong answer: 2^32 as the numerator. Taking the upper half of a
 * product is a shift by 32, and the shift behind it counts too. */
unsigned first(unsigned x)
{
    return x / 12;
}

int second(int x)
{
    return x / 25;
}
