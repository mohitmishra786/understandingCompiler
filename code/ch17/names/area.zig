fn area(width: i32, height: i32) callconv(.c) i32 {
    return width * height;
}

comptime {
    @export(&area, .{ .name = "area_for_c" });
}
