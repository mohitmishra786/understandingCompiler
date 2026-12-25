export fn water(wet: i32) i32 {
    var dry = 10 - wet;
    if (dry < 0) dry = 0;
    return dry * 2;
}
