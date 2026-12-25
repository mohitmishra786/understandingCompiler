#include <stdio.h>
#include "c/station.h"

int main(void)
{
    static const int raw[] = {512, 700, 688, 530};
    printf("%d\n", warmest(raw, 4));
}
