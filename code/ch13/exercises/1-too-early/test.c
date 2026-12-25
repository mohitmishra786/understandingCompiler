#include <pthread.h>
#include "check.h"
void write_departure(int, int);
int read_departure(void);

static void *writer(void *p)
{
    write_departure(17, 45);
    return p;
}

int main(void)
{
    pthread_t t;
    int seen;
    CHECK_SAME(read_departure(), -1, 0);
    pthread_create(&t, NULL, writer, NULL);
    while ((seen = read_departure()) == -1)
        ;
    CHECK_SAME(seen, 17 * 60 + 45, 0);
    pthread_join(t, NULL);
    return 0;
}
