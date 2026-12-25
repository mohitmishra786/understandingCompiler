// ANCHOR: change
/* `paid` is what somebody gave for `pieces`. How much is left? */
double change(double pieces, double price, double paid)
{
    return paid - pieces * price;
}
// ANCHOR_END: change
