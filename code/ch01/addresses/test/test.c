#include "check.h"
struct sample { int count; long total; short level; signed char kind; };
int read_first(const int *), ref_read_first(const int *);
int read_third(const int *), ref_read_third(const int *);
int read_any(const int *, long), ref_read_any(const int *, long);
void set_sample(struct sample *, int), ref_set_sample(struct sample *, int);
long place(long, long), ref_place(long, long);
long place_any(long, long, long), ref_place_any(long, long, long);

int main(void)
{
    int a[64];
    for (int i = 0; i < 64; i++)
        a[i] = (int)random_u32();
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int k = random_below(62), x = (int)check_input(i);
        long y = random_below(1000000), z = random_below(100);
        CHECK_SAME(read_first(a + k), ref_read_first(a + k), k);
        CHECK_SAME(read_third(a + k), ref_read_third(a + k), k);
        CHECK_SAME(read_any(a, k), ref_read_any(a, k), k);
        struct sample s, t;
        memset(&s, 0, sizeof s);
        memset(&t, 0, sizeof t);
        set_sample(&s, x);
        ref_set_sample(&t, x);
        CHECK_BYTES(&s, &t, sizeof s, x);
        CHECK_SAME(place(x, y), ref_place(x, y), x);
        CHECK_SAME(place_any(x, y, z), ref_place_any(x, y, z), x);
    }
    puts("ok");
}
