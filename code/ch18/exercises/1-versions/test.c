#include "check.h"
#include "number.h"
enum { MOST = 40 };

/* The plain way: count the assignments above a line. */
static int count(const struct step *s, int n, char name)
{
    int found = 0;
    for (int i = 0; i < n; i++)
        found += s[i].to == name;
    return found;
}

int main(void)
{
    for (int t = 0; t < 20000; t++) {
        struct step s[MOST];
        for (int i = 0; i < MOST; i++)
            s[i] = (struct step){(char)('a' + random_below(4)), (char)('a' + random_below(5)),
                                 (char)('a' + random_below(5)), -1, -1, -1};
        number(s, MOST);
        for (int i = 0; i < MOST; i++) {
            CHECK_SAME(s[i].left_version, count(s, i, s[i].left), t);
            CHECK_SAME(s[i].right_version, count(s, i, s[i].right), t);
            CHECK_SAME(s[i].to_version, count(s, i + 1, s[i].to), t);
        }
    }
    puts("ok");
}
