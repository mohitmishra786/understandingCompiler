// ANCHOR: refused
int price(int item);
void correct(int *amount);

int price_and_tax(int item)
{
    __attribute__((musttail)) return price(item) + 5;
}

int corrected(int amount)
{
    correct(&amount);
    __attribute__((musttail)) return price(amount);
}
// ANCHOR_END: refused
