// ANCHOR: call
void ask_for_help(void);

int parcel_price(int kilograms)
{
    if (kilograms > 20)
        ask_for_help();
    return kilograms * 2;
}
// ANCHOR_END: call

// ANCHOR: flag
int is_heavy(int kilograms)
{
    return kilograms > 20;
}
// ANCHOR_END: flag
