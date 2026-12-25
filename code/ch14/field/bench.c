/* The time for one character. Usage: bench LABEL FILE, and without them the header. */
#include "../common/bench.h"
#include "c/field.h"
static char text[1 << 20];
static size_t length;
static volatile long sink;

static void split(void *p)
{
    (void)p;
    long fields = 0;
    for (size_t at = 0; at < length; at += (size_t)field_length(text + at) + 1)
        fields++;
    sink = fields;
}

int main(int argc, char **argv)
{
    if (argc < 3) {
        bench_header();
        return 0;
    }
    FILE *f = fopen(argv[2], "r");
    length = f ? fread(text, 1, sizeof text - 1, f) : 0;
    bench(argv[1], split, NULL, (double)length);
}
