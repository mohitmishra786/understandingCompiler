// ANCHOR: count
long commas(const char *text, long n)
{
    long found = 0;
    for (long i = 0; i < n; i++)
        found += text[i] == ',';
    return found;
}
// ANCHOR_END: count
