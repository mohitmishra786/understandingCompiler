// ANCHOR: shipping
int shipping(int weight, int express)
{
    int price = weight * 3;
    if (express)
        price += 15;
    else if (price < 10)
        price = 10;
    return price;
}
// ANCHOR_END: shipping
