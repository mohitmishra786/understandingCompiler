// ANCHOR: four
/* Four products side by side. n is a multiple of 4. */
float four_chains(const float *x, long n)
{
    float a = 1, b = 1, c = 1, d = 1;
    for (long i = 0; i < n; i += 4) {
        a *= x[i];
        b *= x[i + 1];
        c *= x[i + 2];
        d *= x[i + 3];
    }
    return a * b * c * d;
}
// ANCHOR_END: four

// ANCHOR: one
/* The same instructions in the loop, but one product. */
float one_chain(const float *x, long n)
{
    float a = 1;
    for (long i = 0; i < n; i += 4) {
        a *= x[i];
        a *= x[i + 1];
        a *= x[i + 2];
        a *= x[i + 3];
    }
    return a;
}
// ANCHOR_END: one
