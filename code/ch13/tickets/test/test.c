#include <pthread.h>
#include <stdatomic.h>
#include "check.h"
enum { THREADS = 4, EACH = 20000 };
typedef int ticket(void);
ticket next_ticket, next_ticket_cpp, next_ticket_rs, next_ticket_zig;
void one_more(void);
extern atomic_int last_ticket;
static ticket *next;
static atomic_char drawn[THREADS * EACH + 1];

static void *draw(void *p)
{
    for (int i = 0; i < EACH; i++)
        CHECK_SAME(atomic_fetch_add(&drawn[next()], 1), 0, i);
    return p;
}

int main(void)
{
    ticket *const all[] = {next_ticket, next_ticket_cpp, next_ticket_rs, next_ticket_zig};
    for (int k = 0; k < 4; k++) {
        pthread_t t[THREADS];
        next = all[k];
        for (int i = 1; i <= THREADS * EACH; i++)
            drawn[i] = 0;
        for (int i = 0; i < THREADS; i++)
            pthread_create(&t[i], NULL, draw, NULL);
        for (int i = 0; i < THREADS; i++)
            pthread_join(t[i], NULL);
        for (int i = 1; i <= THREADS * EACH; i++)
            CHECK_SAME(drawn[i], 1, i);
    }
    one_more();
    CHECK_SAME(last_ticket, THREADS * EACH + 1, 0);
    puts("ok");
}
