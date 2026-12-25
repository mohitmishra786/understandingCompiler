#include "station.h"

// ANCHOR: sensor
/* The sensor counts from 0 to 1023. Its zero is at minus 64 degrees. */
int celsius(int raw)
{
    return raw / 8 - 64;
}
// ANCHOR_END: sensor
