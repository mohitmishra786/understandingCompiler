/* A name with `static` does not leave the file. If the library had several files, the two
 * functions would need `__attribute__((visibility("hidden")))`: visible for the other files of
 * the library, and not outside of it. Many projects compile with -fvisibility=hidden and mark
 * only the few names that are meant for others. */
static unsigned mix(unsigned sum, unsigned char byte)
{
    return sum * 31 + byte;
}

static unsigned finish(unsigned sum)
{
    return sum ^ sum >> 16;
}

unsigned checksum(const unsigned char *text, int n)
{
    unsigned sum = 7;
    for (int i = 0; i < n; i++)
        sum = mix(sum, text[i]);
    return finish(sum);
}
