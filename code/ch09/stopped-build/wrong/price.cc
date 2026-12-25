constexpr int day_price(int cents_per_second)
{
    return cents_per_second * 60 * 60 * 24;
}
constexpr int price = day_price(30000);
