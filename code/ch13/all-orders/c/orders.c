#include "orders.h"

// ANCHOR: steps
static void left_goes_in(struct room *r) { r->left = 1; }
static void left_looks(struct room *r) { r->left_alone = !r->right; }
static void right_goes_in(struct room *r) { r->right = 1; }
static void right_looks(struct room *r) { r->right_alone = !r->left; }
// ANCHOR_END: steps

// ANCHOR: walk
/* Try every order. `l` and `r` count the steps that are done. */
static void walk(struct room s, step *const left[2],
                 step *const right[2], int l, int r, struct result *out)
{
    if (l + r == 4)
        out->count[s.left_alone][s.right_alone]++;
    if (l < 2) {
        struct room next = s;
        left[l](&next), walk(next, left, right, l + 1, r, out);
    }
    if (r < 2) {
        struct room next = s;
        right[r](&next), walk(next, left, right, l, r + 1, out);
    }
}
// ANCHOR_END: walk

struct result as_written(void)
{
    struct result out = {0};
    step *const left[2] = {left_goes_in, left_looks};
    step *const right[2] = {right_goes_in, right_looks};
    walk((struct room){0}, left, right, 0, 0, &out);
    return out;
}

struct result looked_first(void)
{
    struct result out = {0};
    step *const left[2] = {left_looks, left_goes_in};
    step *const right[2] = {right_looks, right_goes_in};
    walk((struct room){0}, left, right, 0, 0, &out);
    return out;
}
