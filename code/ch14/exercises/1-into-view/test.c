#include "check.h"
#include "pixel.h"
long brightness(const unsigned char *, int);

int main(void)
{
    static unsigned char rgb[3000];
    long want = 0;
    for (int i = 0; i < 3000; i++)
        rgb[i] = (unsigned char)random_u32();
    for (int i = 0; i < 3000; i += 3)
        want += (rgb[i] * 77 + rgb[i + 1] * 150 + rgb[i + 2] * 29) >> 8;
    CHECK_SAME(brightness(rgb, 1000), want, 0);
    CHECK_SAME(gray(255, 255, 255), 255, 0);
}
