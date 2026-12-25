#include <stddef.h>
#include "check.h"
#include "../c/ticket.h"
double price_of(const struct ticket *, long), ref_price_of(const struct ticket *, long);
double sorted_price_of(const struct sorted *, long), ref_sorted_price_of(const struct sorted *, long);
size_t sizes_rs(bool), size_zig(void), offset_zig(size_t);
int size_cpp(void);

int main(void)
{
    static struct ticket t[100];
    static struct sorted s[100];
    for (int i = 0; i < 100; i++)
        t[i].price = s[i].price = i * 0.25;
    for (int i = 0; i < 100; i++) {
        CHECK_SAME(price_of(t, i) == i * 0.25, 1, i);
        CHECK_SAME(ref_price_of(t, i) == i * 0.25, 1, i);
        CHECK_SAME(sorted_price_of(s, i) == i * 0.25, 1, i);
        CHECK_SAME(ref_sorted_price_of(s, i) == i * 0.25, 1, i);
    }
    CHECK_SAME(sizeof(struct ticket), 24, 0);
    CHECK_SAME(sizeof(struct sorted), 16, 0);
    CHECK_SAME(size_cpp(), 16, 0);
    CHECK_SAME(sizes_rs(true), 24, 0);
    CHECK_SAME(sizes_rs(false), 16, 0);
    CHECK_SAME(size_zig(), 16, 0);
    puts("ok");
}
