/* Exercise 4: 56 * x with shifts and one more operation, and without a
 * product. This attempt multiplies by 48. */
unsigned times_56(unsigned x)
{
    return (x << 5) + (x << 4);
}
