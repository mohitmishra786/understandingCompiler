#include "robot.h"

// ANCHOR: robot
struct place walk(const unsigned char *order, long n)
{
    struct place p = {0, 0, 1};
    for (long i = 0; i < n; i++)
        switch (order[i]) {
        case NORTH: p.y += p.step; break;
        case SOUTH: p.y -= p.step; break;
        case EAST: p.x += p.step; break;
        case WEST: p.x -= p.step; break;
        case FASTER: p.step = p.step * 3 % 64; break;
        case SLOWER: p.step /= 5; break;
        case HOME: p.x = p.y = 0; break;
        case TURN: { long x = p.x; p.x = -p.y; p.y = x; break; }
        }
    return p;
}
// ANCHOR_END: robot
