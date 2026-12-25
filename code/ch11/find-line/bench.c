/* A line of 4095 letters. */
#include "../common/bench.h"
long line_end(const char *, long), line_end_plain(const char *, long);
static char text[4096];
static volatile long sink;
struct work { long (*run)(const char *, long); };
static void go(void *w) { for (int r = 0; r < 100; r++) sink = ((struct work *)w)->run(text, sizeof text); }

int main(void)
{
    memset(text, 'x', sizeof text);
    text[4095] = '\n';
    struct work plain = {line_end_plain}, sixteen = {line_end};
    bench_header();
    bench("one at a time", go, &plain, 100.0 * sizeof text);
    bench("sixteen at a time", go, &sixteen, 100.0 * sizeof text);
}
