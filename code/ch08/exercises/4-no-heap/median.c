/* Exercise 4: the middle one of the last five numbers. It is called for each
 * sample of a signal, and each time it asks for memory and gives it back.
 * Write it without the heap. */
#include <stdlib.h>
#include <string.h>

int median5(const int *x)
{
    int *t = malloc(5 * sizeof *t);
    if (!t)
        abort();
    memcpy(t, x, 5 * sizeof *t);
    for (int i = 1; i < 5; i++)
        for (int k = i; k > 0 && t[k - 1] > t[k]; k--) {
            int old = t[k];
            t[k] = t[k - 1];
            t[k - 1] = old;
        }
    int middle = t[2];
    free(t);
    return middle;
}
