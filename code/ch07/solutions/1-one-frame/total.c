/* The sum so far travels with the call as an argument. Then nothing is left
 * to do after the call, and it becomes a jump back to the start.
 *
 * The order has changed. The first version adds from the end of the array,
 * this one from its beginning. That is why the compiler could not do it for
 * you: for other floats the two sums can differ in the last digit.
 *
 * A common wrong answer keeps the addition outside, as in
 * return total_from(x + 1, n - 1, 0) + x[0]. The call is not the last thing. */

static float total_from(const float *x, int n, float sum)
{
    if (n == 0)
        return sum;
    return total_from(x + 1, n - 1, sum + x[0]);
}

float total(const float *x, int n)
{
    return total_from(x, n, 0);
}
