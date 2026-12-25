#include "check.h"
int visitor(int *);

int main(void)
{
    int count = 0;
    for (int i = 1; i < 100000; i++)
        CHECK_SAME(visitor(&count), i, i);
    puts("ok");
}
