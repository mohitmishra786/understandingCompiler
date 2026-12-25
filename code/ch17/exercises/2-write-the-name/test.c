#include "check.h"
void linker_name(char *out, const char *name, const char *types);

int main(void)
{
    static const char *const t[][3] = {{"area", "ii", "_Z4areaii"}, {"area", "d", "_Z4aread"},
                                       {"stop", "", "_Z4stopv"}, {"f", "c", "_Z1fc"},
                                       {"a_rather_long_name", "id", "_Z18a_rather_long_nameid"}};
    for (int i = 0; i < 5; i++) {
        char out[64];
        linker_name(out, t[i][0], t[i][1]);
        CHECK_SAME(strcmp(out, t[i][2]), 0, i);
    }
    puts("ok");
}
