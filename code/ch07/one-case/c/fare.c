// ANCHOR: fare
enum vehicle { BUS, TRAIN, TAXI };

static int fare(enum vehicle v, int km)
{
    if (v == BUS)
        return 3;
    if (v == TRAIN)
        return 2 + km / 10;
    return 4 + 2 * km;
}

int taxi(int km)
{
    return fare(TAXI, km);
}
// ANCHOR_END: fare

int any(int v, int km)
{
    return fare(v, km);
}
