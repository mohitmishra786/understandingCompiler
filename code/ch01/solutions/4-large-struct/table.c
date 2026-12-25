/* The address of a struct has 8 bytes, however large the struct is, and it
 * travels in a register. The function reads the values where they are.
 *
 * `const` tells the reader that sum_of changes nothing. It does not help the
 * compiler, and it does not cost anything either.
 *
 * Common wrong answer: make the struct smaller. A struct of 16 bytes or less
 * is passed in registers, but this one is 512 bytes of data. */
struct table {
    long value[64];
};

__attribute__((noinline)) static long sum_of(const struct table *t)
{
    long sum = 0;
    for (int i = 0; i < 64; i++)
        sum += t->value[i];
    return sum;
}

long both(const struct table *a, const struct table *b)
{
    return sum_of(a) - sum_of(b);
}
