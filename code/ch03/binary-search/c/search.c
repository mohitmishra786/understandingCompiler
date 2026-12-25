#include <stddef.h>

// ANCHOR: broken
/* Wrong for an empty array and for a key below the first element. */
long find_broken(const int *a, size_t size, int key)
{
    size_t low = 0, high = size - 1;
    while (low <= high) {
        size_t middle = (low + high) / 2;
        if (a[middle] == key)
            return (long)middle;
        if (a[middle] < key)
            low = middle + 1;
        else
            high = middle - 1;
    }
    return -1;
}
// ANCHOR_END: broken

// ANCHOR: fixed
/* The key can only be in the part from low up to, but not at, high. */
long find(const int *a, size_t size, int key)
{
    size_t low = 0, high = size;
    while (low < high) {
        size_t middle = low + (high - low) / 2;
        if (a[middle] == key)
            return (long)middle;
        if (a[middle] < key)
            low = middle + 1;
        else
            high = middle;
    }
    return -1;
}
// ANCHOR_END: fixed
