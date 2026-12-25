// ANCHOR: half
static int half_size(int x)
{
    [[assume(x >= 0)]];
    return x / 2;
}
// ANCHOR_END: half

extern "C" int half_size_cpp(int x) { return half_size(x); }
