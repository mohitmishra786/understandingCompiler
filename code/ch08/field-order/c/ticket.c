#include "ticket.h"

double price_of(const struct ticket *t, long i)
{
    return t[i].price;
}

double sorted_price_of(const struct sorted *t, long i)
{
    return t[i].price;
}
