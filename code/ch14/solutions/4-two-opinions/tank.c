/* Because this file includes the header too, a wrong type in it is an error of the
 * compiler, and nobody has to wait for the linker. */
#include "tank.h"

double level = 72.5;

void drain(double liters)
{
    level -= liters;
}
