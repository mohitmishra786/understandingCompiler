#include "check.h"
#include "field.h"
static int searches;

int search(const struct kind *k, char name)
{
    searches++;
    return (int)(strchr(k->names, name) - k->names);
}

int main(void)
{
    static const struct kind kind[] = {{"abc"}, {"xbyca"}, {"cab"}};
    struct cache line[3] = {{0}};
    int changes = 0;
    const struct kind *last[3] = {NULL};
    for (int i = 0; i < 100000; i++) {
        int l = random_below(3);
        const struct kind *k = &kind[random_below(50) ? l : random_below(3)];
        changes += k != last[l];
        last[l] = k;
        char name = (char)('a' + l);
        CHECK_SAME(field(&line[l], k, name), strchr(k->names, name) - k->names, i);
    }
    if (searches > changes) {
        printf("%d searches, and the kind changed only %d times\n", searches, changes);
        return 1;
    }
    puts("ok");
}
