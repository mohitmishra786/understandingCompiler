// ANCHOR: leaf
long leaf(long a, long b)
{
    long product = a * b;
    return product + (a + b);
}
// ANCHOR_END: leaf

// ANCHOR: digit
int pick_digit(int which)
{
    volatile int digits[4] = {3, 1, 4, 1};
    return digits[which & 3];
}
// ANCHOR_END: digit
