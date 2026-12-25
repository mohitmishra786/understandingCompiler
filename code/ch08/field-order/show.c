#include <stddef.h>
#include <stdio.h>
#include "c/ticket.h"

#define SHOW(type)                                                            \
    printf("C    %-7s %2zu bytes: paid %zu, price %zu, used %zu, seat %zu\n", \
           #type, sizeof(struct type), offsetof(struct type, paid),           \
           offsetof(struct type, price), offsetof(struct type, used),         \
           offsetof(struct type, seat))

int main(void)
{
    SHOW(ticket);
    SHOW(sorted);
}
