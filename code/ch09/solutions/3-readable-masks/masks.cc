/* consteval is stricter than constexpr: such a function runs only in the
 * compiler. So the text never reaches the program, at any level of
 * optimization. A wrong character stops the build, because `throw` cannot
 * be evaluated there. */

consteval unsigned bits(const char *s)
{
    unsigned value = 0;
    for (; *s; s++) {
        if (*s == ' ')
            continue;
        if (*s != '0' && *s != '1')
            throw "only 0, 1 and spaces";
        value = value * 2 + (*s == '1');
    }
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
