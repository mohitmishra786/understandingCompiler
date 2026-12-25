#include "pixel.h"

int gray(int red, int green, int blue)
{
    return (red * 77 + green * 150 + blue * 29) >> 8;
}
