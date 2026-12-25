// ANCHOR: signed
long from_int(int x)
{
    return x;
}
// ANCHOR_END: signed

// ANCHOR: unsigned
unsigned long from_unsigned(unsigned x)
{
    return x;
}
// ANCHOR_END: unsigned

// ANCHOR: bytes
int from_signed_byte(signed char x)
{
    return x;
}

int from_byte(unsigned char x)
{
    return x;
}
// ANCHOR_END: bytes

// ANCHOR: cut
int low_half(long x)
{
    return (int)x;
}
// ANCHOR_END: cut
