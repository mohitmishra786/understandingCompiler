extern "C" int log_fare(int cents);

// ANCHOR: fare
template <int Share> int discount(int cents)
{
    return cents - cents / Share;
}

extern "C" int fare_cpp(int zones)
{
    return log_fare(discount<8>(120 + 80 * zones));
}
// ANCHOR_END: fare
