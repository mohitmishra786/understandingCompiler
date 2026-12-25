/* Exercise 1: give each value a name of its own. The program is a list of steps, and each
 * step sets one of 26 variables from two others: to = left op right.
 *
 * Write into each step the versions that it means. A variable that nobody has set yet has
 * version 0. Its first assignment makes version 1, the next one version 2, and so on. */
#include "number.h"

void number(struct step *s, int n)
{
    for (int i = 0; i < n; i++)
        s[i].left_version = s[i].right_version = s[i].to_version = 0;
}
