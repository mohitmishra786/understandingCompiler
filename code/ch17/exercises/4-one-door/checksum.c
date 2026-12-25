/* Exercise 4: a shared library with one function for its users. The other names are its own
 * business, but everybody can see and replace them, and the calls go through the table.
 * Only `checksum` may be visible from outside. */
unsigned mix(unsigned sum, unsigned char byte)
{
    return sum * 31 + byte;
}

unsigned finish(unsigned sum)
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
