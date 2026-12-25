/* The element is read before the index is checked. For i = n that is a load
 * from memory that does not belong to the table, even if the value is thrown
 * away. It may stop the program, and a compiler that knows the size of the
 * table may conclude that the index was good and drop the check.
 *
 * GCC and Clang usually move the load behind the check, so the listings look
 * alike. That is a favor and no excuse. */
int at(const int *table, int n, int i, int other)
{
    if (i < 0 || i >= n)
        return other;
    return table[i];
}
