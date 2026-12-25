/* Exercise 3: masks are easier to read in groups, as in "1111 0000". `bits`
 * turns such a text into a number, but it does not know about the spaces.
 * Repair it, and make sure that no text and no loop is left in the program. */

static unsigned bits(const char *s)
{
    unsigned value = 0;
    for (; *s; s++)
        value = value * 2 + (*s == '1');
    return value;
}

extern "C" unsigned high_half(unsigned char x)
{
    return x & bits("1111 0000");
}

extern "C" unsigned every_fourth(unsigned x)
{
    return x & bits("0001 0001 0001 0001");
}
