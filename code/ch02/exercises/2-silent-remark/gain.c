/* Exercise 2: Clang reports that it does not vectorize this loop. Ask it for
 * the reason, and change the function so that the remark disappears. The
 * results must stay the same.
 *
 *   clang -O2 -Rpass-missed=loop-vectorize -Rpass-analysis=loop-vectorize \
 *         -c gain.c
 */
struct filter {
    long count;
    long offset;
    long last; /* the last value that was written */
};

void apply_offset(struct filter *f, long *samples)
{
    for (long i = 0; i < f->count; i++) {
        samples[i] += f->offset;
        f->last = samples[i];
    }
}
