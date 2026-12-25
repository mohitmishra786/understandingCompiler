#include "check.h"
int boxes(int, int, int *);

int main(void)
{
    for (int i = 0; i < 1000000; i++) {
        int pieces = random_below(1000000), per_box = 1 + random_below(100), left;
        CHECK_SAME(boxes(pieces, per_box, &left), pieces / per_box, i);
        CHECK_SAME(left, pieces % per_box, i);
    }
    puts("ok");
}
