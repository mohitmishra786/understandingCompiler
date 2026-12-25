/* The samples are of type long, and so are count, offset and last. The
 * compiler has to assume that samples[i] and f->count are the same memory, so
 * the number of rounds may change in every round. The same is true for the
 * offset, and last is written in every round.
 *
 * Nobody would call the function in such a way. The source says so when it
 * reads the count and the offset once, in front of the loop, and writes last
 * once, behind it.
 *
 * Common wrong answer: a pragma that orders the compiler to vectorize. The
 * loads and stores of the struct are still in the loop, and the number of
 * rounds is still unknown, so the remark stays. */
struct filter {
    long count;
    long offset;
    long last;
};

void apply_offset(struct filter *f, long *samples)
{
    long count = f->count, offset = f->offset;
    for (long i = 0; i < count; i++)
        samples[i] += offset;
    if (count > 0)
        f->last = samples[count - 1];
}
