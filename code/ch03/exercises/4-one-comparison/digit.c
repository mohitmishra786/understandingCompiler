/* Exercise 4: the number of a digit character, or -1 for any other character.
 * The source has two comparisons. Write it so that it needs only one, and use
 * no && and no ||. */
int digit_value(int c)
{
    if (c < '0' || c > '9')
        return -1;
    return c - '0';
}
