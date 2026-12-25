// ANCHOR: bill
/* Read the price, note a sale, read the price again. */
int bill(const int *price, int *sold)
{
    int first = *price;
    *sold = 1;
    return first + *price;
}
// ANCHOR_END: bill

// ANCHOR: mean
/* The same, but the note is a double. */
int bill_mean(const int *price, double *mean)
{
    int first = *price;
    *mean = 1;
    return first + *price;
}
// ANCHOR_END: mean

// ANCHOR: shop
struct shop { int price, sold; };

/* The same with two fields of one struct. */
int bill_shop(struct shop *s)
{
    int first = s->price;
    s->sold = 1;
    return first + s->price;
}
// ANCHOR_END: shop
