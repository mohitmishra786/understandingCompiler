#include "inside.h"

// ANCHOR: inside
bool inside(const struct field *f, int x, int y)
{
    return x >= f->left && x < f->right && y >= f->top && y < f->bottom;
}

bool inside_all(const struct field *f, int x, int y)
{
    return (x >= f->left) & (x < f->right)
         & (y >= f->top) & (y < f->bottom);
}
// ANCHOR_END: inside
