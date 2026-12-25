/* Exercise 5: a game piece moves in one of eight directions, from 0 for north
 * over 1 for north-east to 7 for north-west. The switch is one jump with eight
 * targets, and it is not even finished. Replace it by two small tables. */
struct place { int x, y; };

struct place move(struct place p, unsigned direction)
{
    switch (direction % 8) {
    case 0: p.y += 1; break;
    case 1: p.x += 1; p.y += 1; break;
    case 2: p.x += 1; break;
    case 4: p.y -= 1; break;
    case 6: p.x -= 1; break;
    }
    return p;
}
