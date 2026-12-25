/* Exercise 2: the function should return the first position at which `key`
 * can be inserted so that the array stays sorted. It has two faults: one
 * reads outside of the array, and one never ends for some inputs. */
#include <stddef.h>

size_t insert_position(const int *a, size_t size, int key)
{
    size_t low = 0, high = size;
    while (low < high) {
        size_t middle = (low + high + 1) / 2;
        if (a[middle] < key)
            low = middle;
        else
            high = middle - 1;
    }
    return low;
}
