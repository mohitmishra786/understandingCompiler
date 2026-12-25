/* i + 1 is at most n, so the quotient is 0 or 1. A comparison is enough to
 * tell the two cases apart, and no division is needed. The compiler cannot do
 * this for you, because it does not know that i is less than n.
 *
 * Common wrong answer: (i + 1) & (n - 1). It is right only if n is a power of
 * two. */
unsigned next_place(unsigned i, unsigned n)
{
    unsigned next = i + 1;
    return next == n ? 0 : next;
}
