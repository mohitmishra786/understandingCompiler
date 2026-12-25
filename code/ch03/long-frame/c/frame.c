// ANCHOR: frame
void fill(char *text, long size);
long check(const char *text, long a, long b);

long report(long a, long b, long c)
{
    char text[40];
    fill(text, sizeof text);
    long first = check(text, a, b);
    long second = check(text, b, c);
    return first * second + a;
}
// ANCHOR_END: frame
