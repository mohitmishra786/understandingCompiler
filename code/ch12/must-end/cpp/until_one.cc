extern "C" unsigned until_one_cpp(unsigned n);

// ANCHOR: until
unsigned until_one_cpp(unsigned n)
{
    while (n != 1)
        n = n % 2 ? 3 * n + 1 : n / 2;
    return n;
}
// ANCHOR_END: until
