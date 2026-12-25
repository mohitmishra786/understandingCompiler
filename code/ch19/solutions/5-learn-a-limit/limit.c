/* Only the sizes that occur can be interesting limits, so try each of them, and 0. With n calls
 * this takes n * n steps. After sorting the calls by size, one walk would be enough.
 *
 * The common mistake is to stop at the first limit where the size grows again. A few bad calls
 * can be followed by many good ones. */
struct call { int size, change; };

static long change_with(const struct call *c, int n, int limit)
{
    long sum = 0;
    for (int i = 0; i < n; i++)
        sum += c[i].size <= limit ? c[i].change : 0;
    return sum;
}

int learn(const struct call *c, int n)
{
    int best = 0;
    long least = 0;
    for (int i = 0; i < n; i++) {
        long now = change_with(c, n, c[i].size);
        if (now < least || (now == least && c[i].size < best))
            least = now, best = c[i].size;
    }
    return best;
}
