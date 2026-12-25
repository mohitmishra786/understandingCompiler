#include <stdbool.h>

// ANCHOR: field
struct field { int left, right, top, bottom; };
// ANCHOR_END: field
bool inside(const struct field *f, int x, int y);
bool inside_all(const struct field *f, int x, int y);
