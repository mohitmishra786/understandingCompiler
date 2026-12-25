enum { SIDE = 512 };
/* Calls copy(row, column) once for each place of the picture. */
void turn(void (*copy)(int row, int column));
