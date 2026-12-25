#include "check.h"
int label_width(int), ref_label_width(int), dial_france(int), ref_dial_france(int);
int label_width_of(const char *, int), ref_label_width_of(const char *, int);

int main(void)
{
    for (int i = 0; i < 1000; i++) {
        CHECK_SAME(label_width(i), 7 * i, i);
        CHECK_SAME(ref_label_width(i), 7 * i, i);
        CHECK_SAME(dial_france(i), 33000 + i, i);
        CHECK_SAME(ref_dial_france(i), 33000 + i, i);
        CHECK_SAME(label_width_of("glass", i), 5 * i, i);
        CHECK_SAME(ref_label_width_of("glass", i), 5 * i, i);
    }
    puts("ok");
}
