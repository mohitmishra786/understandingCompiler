/* Looks at the bytes that the two functions read and write. */
#include "check.h"
struct plot;
long area(const struct plot *, long);
void grow(struct plot *, long, long);

int main(void)
{
    static _Alignas(16) unsigned char bytes[24 * 10];
    for (int i = 0; i < 10; i++) {
        int width = 3 + i, height = 7 * i + 1, now;
        long owner = 0;
        short tag = (short)i, tag_now;
        unsigned char *p = bytes + 24 * i;
        memcpy(p, &tag, 2);
        memcpy(p + 4, &width, 4);
        memcpy(p + 16, &height, 4);
        CHECK_SAME(area((struct plot *)bytes, i), (long)width * height, i);
        grow((struct plot *)bytes, i, 1000 + i);
        memcpy(&owner, p + 8, 8);
        memcpy(&now, p + 4, 4);
        memcpy(&tag_now, p, 2);
        CHECK_SAME(owner, 1000 + i, i);
        CHECK_SAME(now, width + 1, i);
        CHECK_SAME(tag_now, tag + 1, i);
    }
    return 0;
}
