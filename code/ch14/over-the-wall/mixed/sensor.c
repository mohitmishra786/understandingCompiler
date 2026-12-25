/* The sensor again, in C, for a Zig and a Rust program. */
int celsius(int raw)
{
    return raw / 8 - 64;
}
