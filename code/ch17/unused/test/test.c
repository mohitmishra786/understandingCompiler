#include "check.h"
#include <stdbool.h>
struct link { int from, to; };
void mark(const struct link *, int, int, bool *);
enum { SECTIONS = 12, LINKS = 14 };

int main(void)
{
    for (int t = 0; t < 100000; t++) {
        struct link l[LINKS];
        bool needed[SECTIONS] = {false}, want[SECTIONS] = {true};
        for (int i = 0; i < LINKS; i++)
            l[i] = (struct link){(int)random_below(SECTIONS), (int)random_below(SECTIONS)};
        mark(l, LINKS, 0, needed);
        for (int round = 0; round < SECTIONS; round++) /* the plain way: until nothing changes */
            for (int i = 0; i < LINKS; i++)
                want[l[i].to] |= want[l[i].from];
        for (int s = 0; s < SECTIONS; s++)
            CHECK_SAME(needed[s], want[s], t);
    }
    puts("ok");
}
