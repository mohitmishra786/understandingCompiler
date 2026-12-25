/* Exercise 3: return element i of a table, or `other` if there is no such
 * element. The tests pass without a sanitizer. Why is the function wrong
 * nevertheless? Repair it, and look at the listing before and after. */
int at(const int *table, int n, int i, int other)
{
    int value = table[i];
    if (i < 0 || i >= n)
        return other;
    return value;
}
