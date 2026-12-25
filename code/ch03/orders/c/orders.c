// ANCHOR: orders
struct order {
    long id;
    int cents;
    int paid;
};

long open_cents(const struct order *orders, long count)
{
    long sum = 0;
    for (long i = 0; i < count; i++)
        if (!orders[i].paid)
            sum += orders[i].cents;
    return sum;
}
// ANCHOR_END: orders

// ANCHOR: one
int cents_of(const struct order *orders, long i)
{
    return orders[i].cents;
}
// ANCHOR_END: one
