#include "check.h"
#include "../c/digits.h"
long ref_number(const char *), ref_number_hint(const char *), number_cpp(const char *), number_rs(const char *, size_t);
void clean(int *, long), clean_rare(int *, long), clean_wrong(int *, long), clean_likely(int *, long);
static int refused;
int repair(int reading) { return reading == -1 ? 0 : 7; }
long refuse(const char *text) { (void)text; refused++; return -1; }

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        char text[24];
        long want = random_u32();
        snprintf(text, sizeof text, "%ld", want);
        CHECK_SAME(number(text), want, i);
        CHECK_SAME(ref_number(text), want, i);
        CHECK_SAME(number_hint(text), want, i);
        CHECK_SAME(ref_number_hint(text), want, i);
        CHECK_SAME(number_cpp(text), want, i);
        CHECK_SAME(number_rs(text, strlen(text)), want, i);
    }
    CHECK_SAME(number("12x") + number_hint("/3") + number_cpp("4:"), -3, 0);
    CHECK_SAME(refused, 3, 0);
    CHECK_SAME(number_rs("12x", 3), -3, 0);
    void (*all[])(int *, long) = {clean, clean_rare, clean_wrong, clean_likely};
    for (int i = 0; i < 100000; i++) {
        int bad = (int)random_u32(), want = bad < 0 ? bad == -1 ? 0 : 7 : bad;
        int x[4] = {3, bad, -1, 8};
        all[i % 4](x, 4);
        CHECK_SAME(x[0] + 10 * x[2] + 100 * x[3], 803, i);
        CHECK_SAME(x[1], want, bad);
    }
    puts("ok");
}
