// ANCHOR: largest
template <class T>
__attribute__((noinline))
T largest(const T *x, long n)
{
    T best = x[0];
    for (long i = 1; i < n; i++)
        if (x[i] > best)
            best = x[i];
    return best;
}

extern "C" int largest_int(const int *x, long n)
{
    return largest(x, n);
}

extern "C" double largest_double(const double *x, long n)
{
    return largest(x, n);
}
// ANCHOR_END: largest
