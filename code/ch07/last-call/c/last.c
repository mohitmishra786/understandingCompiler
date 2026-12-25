// ANCHOR: ends
int price(int item);          /* these two are in another file */
void correct(int *amount);

int next_price(int item)
{
    return price(item + 1);
}
// ANCHOR_END: ends

// ANCHOR: after
int price_and_tax(int item)
{
    return price(item) + 5;
}
// ANCHOR_END: after

// ANCHOR: lends
int corrected(int amount)
{
    correct(&amount);
    return price(amount);
}
// ANCHOR_END: lends
