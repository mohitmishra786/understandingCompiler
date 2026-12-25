#include "check.h"
long total(const char *lines, const char *name);

int main(void)
{
    static const char lines[] = "main 3\n"
                                "main;read 20\n"
                                "main;visit 5\n"
                                "main;visit;visit 7\n"
                                "main;visit;visit;compare 12\n"
                                "main;visitor;compare 40\n"
                                "main;read;revisit 100\n";
    static const struct { const char *name; long want; } t[] = {
        {"main", 187}, {"read", 120}, {"visit", 24}, {"compare", 52},
        {"visitor", 40}, {"revisit", 100}, {"sort", 0}};
    for (int i = 0; i < 7; i++)
        CHECK_SAME(total(lines, t[i].name), t[i].want, i);
    puts("ok");
}
