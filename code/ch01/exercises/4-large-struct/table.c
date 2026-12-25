/* Exercise 4: every call of sum_of copies a struct of 512 bytes. Change the
 * parameter of sum_of so that nothing is copied. Keep the attribute, which
 * stops the compiler from removing the call. */
struct table {
    long value[64];
};

__attribute__((noinline)) static long sum_of(struct table t)
{
    long sum = 0;
    for (int i = 0; i < 64; i++)
        sum += t.value[i];
    return sum;
}

long both(const struct table *a, const struct table *b)
{
    return sum_of(*a) - sum_of(*b);
}
