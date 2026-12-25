/* What differs between the cases is only two numbers, so they can be data. A load
 * from a small table does not have to be guessed. The remainder keeps the index
 * inside of the table. */
struct place { int x, y; };

struct place move(struct place p, unsigned direction)
{
    static const signed char dx[8] = {0, 1, 1, 1, 0, -1, -1, -1};
    static const signed char dy[8] = {1, 1, 0, -1, -1, -1, 0, 1};
    p.x += dx[direction % 8];
    p.y += dy[direction % 8];
    return p;
}
