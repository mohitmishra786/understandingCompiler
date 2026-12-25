/* A B B A: the first and the last place together are as late as the two in the middle,
 * 0 + 3 = 1 + 2. A random order is fair only on average, not in each single benchmark. */
int is_b(int i)
{
    return i % 4 == 1 || i % 4 == 2;
}
