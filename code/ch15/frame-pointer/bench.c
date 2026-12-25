/* The time for one person of a tree with 1,023. */
#include "../common/bench.h"
struct person { struct person *mother, *father; int age; };
long ages(const struct person *);
enum { PEOPLE = 1023, REPEAT = 20 };
static struct person all[PEOPLE];
static volatile long sink;

static void work(void *p)
{
    for (int r = 0; r < REPEAT; r++)
        sink = ages(p);
}

int main(int argc, char **argv)
{
    for (int i = 0; i < PEOPLE; i++) {
        int m = 2 * i + 1;
        all[i] = (struct person){m < PEOPLE ? &all[m] : NULL, m < PEOPLE ? &all[m + 1] : NULL, i % 90};
    }
    if (argc < 2)
        bench_header();
    else
        bench(argv[1], work, all, (double)PEOPLE * REPEAT);
}
