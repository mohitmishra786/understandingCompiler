/* Exercise 4: the distance between the lowest and the highest number. The function asks for
 * memory, and the compiler cannot remove this, although the memory is needed for a moment
 * only. Find out who else knows the address, and change the code so that `malloc` disappears
 * from the assembly. Nobody reads `newest`. */
#include <stdlib.h>
struct range { int low, high; };
struct range *newest;

int width(const int *x, int n)
{
    struct range *r = malloc(sizeof *r);
    if (r == NULL)
        return -1;
    newest = r;
    r->low = r->high = x[0];
    for (int i = 1; i < n; i++) {
        if (x[i] < r->low)
            r->low = x[i];
        if (x[i] > r->high)
            r->high = x[i];
    }
    int result = r->high - r->low;
    free(r);
    return result;
}
