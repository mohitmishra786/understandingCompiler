// ANCHOR: half
int half(int x)
{
    return x / 2;
}

int half_size(int x)
{
    if (x < 0)
        __builtin_unreachable();
    return x / 2;
}
// ANCHOR_END: half
