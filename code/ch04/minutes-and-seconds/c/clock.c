// ANCHOR: clock
struct clock { unsigned minutes, seconds; };

struct clock split(unsigned seconds)
{
    struct clock c = {seconds / 60, seconds % 60};
    return c;
}
// ANCHOR_END: clock

// ANCHOR: variable
struct clock split_by(unsigned seconds, unsigned unit)
{
    struct clock c = {seconds / unit, seconds % unit};
    return c;
}
// ANCHOR_END: variable
