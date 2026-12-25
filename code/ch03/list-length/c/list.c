#include <stddef.h>

// ANCHOR: list
struct node {
    int value;
    struct node *next;
};

long list_length(const struct node *n)
{
    long length = 0;
    while (n != NULL) {
        length++;
        n = n->next;
    }
    return length;
}
// ANCHOR_END: list
