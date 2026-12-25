// ANCHOR: read
int read_first(const int *p)
{
    return p[0];
}

int read_third(const int *p)
{
    return p[2];
}

int read_any(const int *p, long i)
{
    return p[i];
}
// ANCHOR_END: read

// ANCHOR: struct
struct sample {
    int count;
    long total;
    short level;
    signed char kind;
};

void set_sample(struct sample *s, int count)
{
    s->count = count;
    s->total = count;
    s->level = (short)count;
    s->kind = (signed char)count;
}
// ANCHOR_END: struct

// ANCHOR: compute
long place(long start, long row)
{
    return start + row * 8 + 16;
}

long place_any(long start, long row, long size)
{
    return start + row * size + 16;
}
// ANCHOR_END: compute
