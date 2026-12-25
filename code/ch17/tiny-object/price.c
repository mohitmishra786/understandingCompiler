int tax(int cents);

int price(int cents)
{
    return cents + tax(cents);
}
