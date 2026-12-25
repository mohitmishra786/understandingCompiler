const Header = extern struct {
    kind: u16,
    length: u32,
};
comptime {
    if (@sizeOf(Header) != 6) @compileError("the format has 6 bytes");
}
