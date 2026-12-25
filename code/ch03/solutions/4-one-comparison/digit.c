/* Subtract '0' first. A digit gives 0 to 9. A smaller character gives a
 * negative number, and as an unsigned number this is larger than 9, too. So
 * one unsigned comparison finds both cases, and the difference is already the
 * result.
 *
 * Common wrong answer: a signed comparison of the difference with 9. It
 * accepts everything below '0'. */
int digit_value(int c)
{
    unsigned value = (unsigned)c - '0';
    return value <= 9 ? (int)value : -1;
}
