// ANCHOR: fare
static int discount(int cents)
{
    return cents - cents / 8;
}

int log_fare(int cents);

int fare(int zones)
{
    return log_fare(discount(120 + 80 * zones));
}
// ANCHOR_END: fare
