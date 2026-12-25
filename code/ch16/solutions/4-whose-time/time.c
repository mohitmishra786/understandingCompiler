/* Go through the names of each line, compare whole names, and count a line once. A stack is
 * one moment. A function that stands in it twice was still running only once. If each
 * appearance counts, a function that calls itself can have more than 100%. */
#include <stdlib.h>
#include <string.h>

long total(const char *lines, const char *name)
{
    long sum = 0;
    size_t length = strlen(name);
    for (const char *p = lines; *p != '\0';) {
        int found = 0;
        const char *space = strchr(p, ' ');
        while (p < space) {
            size_t n = strcspn(p, "; ");
            found |= n == length && memcmp(p, name, n) == 0;
            p += n + (p[n] == ';');
        }
        sum += found ? atol(space) : 0;
        p = strchr(space, '\n') + 1;
    }
    return sum;
}
