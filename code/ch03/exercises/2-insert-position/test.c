#include "check.h"
#include <unistd.h>
size_t insert_position(const int *, size_t, int);

int main(void)
{
    alarm(20); /* a loop that never ends fails the test */
    for (int n = 0; n <= 40; n++) {
        int *a = malloc((size_t)n * sizeof *a + 1);
        for (int i = 0; i < n; i++)
            a[i] = i / 3 * 5;
        for (int key = -1; key < 80; key++) {
            int want = 0;
            while (want < n && a[want] < key)
                want++;
            CHECK_SAME(insert_position(a, (size_t)n, key), want, key);
        }
        free(a);
    }
    return 0;
}
