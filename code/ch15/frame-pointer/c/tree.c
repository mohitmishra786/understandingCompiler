#include <stddef.h>

// ANCHOR: tree
struct person { struct person *mother, *father; int age; };

/* The sum of the ages of a person and all known ancestors. */
long ages(const struct person *p)
{
    if (p == NULL)
        return 0;
    return p->age + ages(p->mother) + ages(p->father);
}
// ANCHOR_END: tree
