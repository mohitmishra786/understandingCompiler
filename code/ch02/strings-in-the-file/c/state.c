// ANCHOR: state
const char *state_text(int ready)
{
    return ready ? "ready" : "not ready";
}
// ANCHOR_END: state

// ANCHOR: average
double average(double a, double b)
{
    return (a + b) * 0.5;
}
// ANCHOR_END: average
