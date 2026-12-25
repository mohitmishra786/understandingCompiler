/* Go from the end to the start. A value is alive between its last use and the step that makes
 * it, and from the end we meet the last use first. So one look at each step is enough. The
 * common mistake is to count the operands of a step that nobody needs: then a dead value keeps
 * others alive. */
#include <stdbool.h>
struct step { int left, right; };

static int use(bool *alive, int value)
{
    if (value < 0 || alive[value])
        return 0;
    alive[value] = true;
    return 1;
}

int registers(const struct step *s, int n, int result)
{
    bool alive[1000] = {false};
    int now = use(alive, result), most = 0;
    for (int i = n - 1; i >= 0; i--) {
        most = now > most ? now : most;
        if (!alive[i])
            continue;
        now -= 1;
        now += use(alive, s[i].left) + use(alive, s[i].right);
    }
    return most;
}
