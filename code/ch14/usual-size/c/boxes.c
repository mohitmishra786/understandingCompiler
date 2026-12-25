// ANCHOR: boxes
/* How many full boxes are there, and how many pieces are left? */
int boxes(int pieces, int per_box, int *left)
{
    *left = pieces % per_box;
    return pieces / per_box;
}
// ANCHOR_END: boxes
