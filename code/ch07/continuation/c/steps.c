// ANCHOR: plain
static int price_of(int item)
{
    return item * 3 + 1;
}

int bill(int item, int shipping)
{
    int price = price_of(item);
    return price + shipping;
}
// ANCHOR_END: plain

// ANCHOR: then
struct rest {
    int (*run)(struct rest *self, int result);
    int shipping;
};

int price_then(int item, struct rest *rest)
{
    return rest->run(rest, item * 3 + 1);
}

static int add_shipping(struct rest *self, int price)
{
    return price + self->shipping;
}

int bill_then(int item, int shipping)
{
    struct rest rest = {add_shipping, shipping};
    return price_then(item, &rest);
}
// ANCHOR_END: then
