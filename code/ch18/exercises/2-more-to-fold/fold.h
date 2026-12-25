#include <stdbool.h>
/* A number that is known, or a value of which we only know which one it is. */
struct operand { bool known; int number; int value; };
enum { NOTHING = -1 };
struct operand fold(struct operand a, char op, struct operand b);
