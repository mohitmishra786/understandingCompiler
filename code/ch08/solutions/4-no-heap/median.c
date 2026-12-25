/* The size is known and small, and the numbers are not needed after the
 * return. That is what the stack is for. No memory is requested, nothing can
 * fail, and nothing has to be given back.
 *
 * The compiler did not do this for you, because the numbers go through a loop
 * with an index that it does not know. For two fields with fixed places, as
 * in section 8.11, it can. */
#include <string.h>

int median5(const int *x)
{
    int t[5];
    memcpy(t, x, sizeof t);
    for (int i = 1; i < 5; i++)
        for (int k = i; k > 0 && t[k - 1] > t[k]; k--) {
            int old = t[k];
            t[k] = t[k - 1];
            t[k - 1] = old;
        }
    return t[2];
}
