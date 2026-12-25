#include "guard.h"

int plain(int cents)
{
    return cents + cents / 4;
}

int reduced(int cents)
{
    return cents / 2;
}
