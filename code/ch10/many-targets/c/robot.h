enum order { NORTH, SOUTH, EAST, WEST, FASTER, SLOWER, HOME, TURN, ORDERS };
struct place { long x, y, step; };
struct place walk(const unsigned char *order, long n);
