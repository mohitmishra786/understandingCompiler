/* Two facts must stay true in every round: all elements in front of `low` are
 * smaller than the key, and all elements from `high` on are not.
 *
 * middle has to be below high, because high may be the size, and a[size] does
 * not exist. Rounding down guarantees it.
 *
 * If a[middle] is smaller than the key, middle and everything in front of it
 * is done, so low becomes middle + 1. Otherwise middle itself may be the
 * answer, so high becomes middle. Each round makes the part smaller, so the
 * loop ends.
 *
 * Common wrong answer: high = size - 1. It wraps around for an empty array,
 * and it can never return the position behind the last element. */
#include <stddef.h>

size_t insert_position(const int *a, size_t size, int key)
{
    size_t low = 0, high = size;
    while (low < high) {
        size_t middle = low + (high - low) / 2;
        if (a[middle] < key)
            low = middle + 1;
        else
            high = middle;
    }
    return low;
}
