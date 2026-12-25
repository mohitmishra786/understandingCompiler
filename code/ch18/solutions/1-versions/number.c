/* One counter for each variable. The two operands are read before the new value exists, so
 * they get their versions first. The common mistake is to count up too early: in x = x + y
 * the x on the right is still the old one. */
#include "number.h"

void number(struct step *s, int n)
{
    int newest[26] = {0};
    for (int i = 0; i < n; i++) {
        s[i].left_version = newest[s[i].left - 'a'];
        s[i].right_version = newest[s[i].right - 'a'];
        s[i].to_version = ++newest[s[i].to - 'a'];
    }
}
