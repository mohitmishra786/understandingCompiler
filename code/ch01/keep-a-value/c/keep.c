// ANCHOR: keep
long tax(long price);

long total(long price)
{
    return price * 5 + tax(price);
}
// ANCHOR_END: keep

// ANCHOR: address
void read_sensor(int *result);

int twice_the_sensor(void)
{
    int value;
    read_sensor(&value);
    return value * 2;
}
// ANCHOR_END: address
