/* What this processor can do, and which copy of total it runs. */
#include <stdio.h>
#define SHOW(name) printf("%-10s %s\n", name, __builtin_cpu_supports(name) ? "yes" : "no")

int main(void)
{
    SHOW("sse2");
    SHOW("sse4.2");
    SHOW("avx");
    SHOW("avx2");
    SHOW("avx512f");
}
