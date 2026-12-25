/* The address was stored in a global variable, where every other file can find it. So the
 * object escapes, and it must really exist. A local struct whose address goes nowhere is not
 * even in the frame: each field becomes a value in a register. Without the global variable the
 * compiler would also remove the malloc by itself, but there is no reason to rely on it. */
struct range { int low, high; };

int width(const int *x, int n)
{
    struct range r = {x[0], x[0]};
    for (int i = 1; i < n; i++) {
        if (x[i] < r.low)
            r.low = x[i];
        if (x[i] > r.high)
            r.high = x[i];
    }
    return r.high - r.low;
}
