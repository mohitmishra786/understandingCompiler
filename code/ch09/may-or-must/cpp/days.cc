// ANCHOR: days
constexpr int days_in(int month) /* month 1 to 12, not a leap year */
{
    if (month == 2)
        return 28;
    return 30 + (month + month / 8) % 2;
}

extern "C" int may()
{
    return days_in(5); /* here the compiler may decide */
}

extern "C" int must()
{
    constexpr int days = days_in(5); /* here it has no choice */
    return days;
}

extern "C" int cannot(int month)
{
    return days_in(month);
}
// ANCHOR_END: days
