/* One function called from 256 places, or 256 copies of it. The places run
 * one after the other, and then one of them runs 256 times. */
#include "../common/bench.h"
#include "c/row.h"
enum { REPEAT = 200 };
static uint32_t v[16];

static void round_trip(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        for (int k = 0; k < SITES; k++)
            sites[k](v);
}

static void one_site(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT * SITES; r++)
        sites[7](v);
}

/* Linux lists the small memories of each core in files. */
static void print_code_memory(void)
{
    char name[80], kind[20] = "", size[20] = "";
    for (int i = 0; i < 4; i++) {
        snprintf(name, sizeof name, "/sys/devices/system/cpu/cpu0/cache/index%d/type", i);
        FILE *f = fopen(name, "r");
        if (!f)
            break;
        int found = fscanf(f, "%19s", kind) == 1 && kind[0] == 'I';
        fclose(f);
        if (!found)
            continue;
        snprintf(name, sizeof name, "/sys/devices/system/cpu/cpu0/cache/index%d/size", i);
        f = fopen(name, "r");
        if (f && fscanf(f, "%19s", size) == 1)
            printf("closest memory for code: %s\n", size);
        if (f)
            fclose(f);
    }
}

int main(void)
{
    print_code_memory();
    bench_header();
    bench("256 places in turn", round_trip, 0, (double)SITES * REPEAT);
    bench("the same place", one_site, 0, (double)SITES * REPEAT);
}
