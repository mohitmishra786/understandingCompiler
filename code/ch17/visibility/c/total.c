// ANCHOR: open
/* Everybody may use rate, and may bring another rate. */
int rate(int cents)
{
    return cents * 19 / 100;
}

int total(int a, int b)
{
    return rate(a) + rate(b);
}
// ANCHOR_END: open

// ANCHOR: hidden
/* This one stays inside of the library. */
__attribute__((visibility("hidden"))) int rate_inside(int cents)
{
    return cents * 19 / 100;
}

int total_inside(int a, int b)
{
    return rate_inside(a) + rate_inside(b);
}
// ANCHOR_END: hidden
