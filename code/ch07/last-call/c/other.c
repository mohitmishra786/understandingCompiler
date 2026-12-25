int price(int item)
{
    return item % 7 * 3 + 1;
}

void correct(int *amount)
{
    if (*amount < 0)
        *amount = 0;
}
