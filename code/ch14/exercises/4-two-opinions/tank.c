/* The tank. It was a float once, and one file has not heard of the change. */
double level = 72.5;

void drain(double liters)
{
    level -= liters;
}
