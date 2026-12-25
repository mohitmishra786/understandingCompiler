#include "check.h"
#include "queue.h"

int main(void)
{
    struct places p = places();
    CHECK_SAME(p.alignment % 64, 0, p.alignment);
    CHECK_SAME(p.head / 64 != p.tail / 64, 1, p.tail);
    CHECK_SAME(p.head / 64 != p.room / 64, 1, p.room);
    CHECK_SAME(p.tail / 64 != p.room / 64, 1, p.room);
    return 0;
}
