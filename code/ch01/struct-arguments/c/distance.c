struct point {
    double x, y;
};

// ANCHOR: points
double weighted_distance(struct point a, struct point b, double weight)
{
    double dx = b.x - a.x;
    double dy = b.y - a.y;
    return weight * (dx * dx + dy * dy);
}
// ANCHOR_END: points

// ANCHOR: many
long seventh(long a, long b, long c, long d, long e, long f, long g)
{
    return a + g - (b + c + d + e + f);
}
// ANCHOR_END: many

// ANCHOR: large
struct reading {
    long sensor, time, value;
};

long value_of(struct reading r)
{
    return r.value;
}
// ANCHOR_END: large
