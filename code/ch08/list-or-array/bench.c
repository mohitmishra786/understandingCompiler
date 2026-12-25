/* The same numbers in an array, in a list that lies in order, and in a list
 * whose nodes are scattered. */
#include "../common/bench.h"
#include "c/sums.h"
enum { FEW = 1000, MANY = 2000000 };
static long array[MANY];
static struct node tidy[MANY], mixed[MANY];
static int order[MANY];
static volatile long sink;
static long count;

static void go_array(void *unused)
{
    (void)unused;
    for (long r = 0; r < MANY / count; r++)
        sink = sum_array(array, count);
}

static void go_list(void *first)
{
    for (long r = 0; r < MANY / count; r++)
        sink = sum_list(first);
}

static void measure(int n, const char *text)
{
    uint64_t state = 88172645463325252u;
    char name[40];
    count = n;
    for (int i = 0; i < n; i++) {
        order[i] = i;
        array[i] = i;
        tidy[i] = (struct node){i + 1 < n ? &tidy[i + 1] : 0, i};
    }
    for (int i = n - 1; i > 1; i--) { /* the first node stays the first */
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        int k = 1 + (int)(state % (uint64_t)i), old = order[i];
        order[i] = order[k];
        order[k] = old;
    }
    for (int i = 0; i < n; i++)
        mixed[order[i]] = (struct node){i + 1 < n ? &mixed[order[i + 1]] : 0, i};
    snprintf(name, sizeof name, "%s, array", text);
    bench(name, go_array, 0, MANY);
    snprintf(name, sizeof name, "%s, tidy list", text);
    bench(name, go_list, tidy, MANY);
    snprintf(name, sizeof name, "%s, mixed list", text);
    bench(name, go_list, mixed, MANY);
}

int main(void)
{
    bench_header();
    measure(FEW, "1000");
    measure(MANY, "2000000");
}
