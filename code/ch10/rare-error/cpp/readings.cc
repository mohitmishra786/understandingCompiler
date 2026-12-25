extern "C" int repair(int reading);

// ANCHOR: likely
extern "C" void clean_likely(int *x, long n)
{
    for (long i = 0; i < n; i++)
        if (x[i] < 0) [[likely]] /* wrong as well */
            x[i] = repair(x[i]);
}
// ANCHOR_END: likely
