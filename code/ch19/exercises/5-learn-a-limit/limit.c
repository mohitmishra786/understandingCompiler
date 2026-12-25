/* Exercise 5: learn a rule from examples. For each call somebody has measured the size of the
 * function that is called, and by how many bytes the program changes if this call is expanded.
 * A negative change is good.
 *
 * Return the limit for which the program becomes smallest, if all calls with size <= limit are
 * expanded and no others. If several are equally good, return the smallest one. 0 expands
 * nothing. So far the limit is a number that somebody liked. */
struct call { int size, change; };

int learn(const struct call *c, int n)
{
    (void)c, (void)n;
    return 45;
}
