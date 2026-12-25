/* First the rules in which one side is unknown, then the computation. The common mistake is
 * 8 / 0: the compiler itself would crash. The program may never reach this line, so the
 * division stays and fails when it runs, if it runs. For x / x the same care is needed, because
 * x could be 0. That is why it is not among the rules. */
#include "fold.h"

static bool is(struct operand x, int number)
{
    return x.known && x.number == number;
}

struct operand fold(struct operand a, char op, struct operand b)
{
    struct operand zero = {.known = true}, nothing = {.value = NOTHING};
    if (op == '*' && (is(a, 0) || is(b, 0)))
        return zero;
    if (op == '-' && !a.known && !b.known && a.value == b.value)
        return zero;
    if ((op == '+' && is(a, 0)) || (op == '*' && is(a, 1)))
        return b;
    if (((op == '+' || op == '-') && is(b, 0)) || ((op == '*' || op == '/') && is(b, 1)))
        return a;
    if (!a.known || !b.known || (op == '/' && b.number == 0))
        return nothing;
    int x = a.number, y = b.number;
    int result = op == '+' ? x + y : op == '-' ? x - y : op == '*' ? x * y : x / y;
    return (struct operand){.known = true, .number = result};
}
