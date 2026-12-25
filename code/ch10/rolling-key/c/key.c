// ANCHOR: key
unsigned key_of(const unsigned char *x, long n)
{
    unsigned key = 1;
    for (long i = 0; i < n; i++)
        if (x[i] != ' ')
            key = key * 31 + x[i];
    return key;
}
// ANCHOR_END: key
