/* Exercise 2: this function gets a, op and b, with op one of + - * /. If the result is known
 * or is one of the operands, it returns it. If an instruction is needed, it returns an
 * operand with the value NOTHING.
 *
 * So far it can only compute with two known numbers. Add x + 0, x * 1, x * 0, x - x and
 * their relatives. And there are divisions that it must not compute. */
#include "fold.h"

struct operand fold(struct operand a, char op, struct operand b)
{
    if (!a.known || !b.known)
        return (struct operand){.value = NOTHING};
    int x = a.number, y = b.number;
    int result = op == '+' ? x + y : op == '-' ? x - y : op == '*' ? x * y : x / y;
    return (struct operand){.known = true, .number = result};
}
