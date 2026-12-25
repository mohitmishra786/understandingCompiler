// ANCHOR: share
struct share {
    long each, rest;
};

struct share share_out(long things, long people)
{
    struct share s = {things / people, things % people};
    return s;
}
// ANCHOR_END: share

// ANCHOR: three
struct three {
    long first, second, third;
};

struct three count_up(long from)
{
    struct three t = {from, from + 1, from + 2};
    return t;
}
// ANCHOR_END: three
