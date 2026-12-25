// ANCHOR: parking
int parking(int minutes)
{
    int free = 15;
    int cents_per_hour = 240;
    int cents = cents_per_hour / 60;
    int paid = minutes - free;
    return paid * cents;
}
// ANCHOR_END: parking

// ANCHOR: week
int minutes_per_week(void)
{
    int hours = 24;
    int day = hours * 60;
    int week = 7 * day;
    if (week > 10000)
        return week;
    return 0;
}
// ANCHOR_END: week
