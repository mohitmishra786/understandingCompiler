// ANCHOR: fare
const Vehicle = enum { bus, train, taxi };

fn fare(v: Vehicle, km: i32) i32 {
    return switch (v) {
        .bus => 3,
        .train => 2 + @divTrunc(km, 10),
        .taxi => 4 +% 2 *% km,
    };
}

export fn taxi_zig(km: i32) i32 {
    return fare(.taxi, km);
}
// ANCHOR_END: fare
export fn any_zig(v: u8, km: i32) i32 {
    return fare(@enumFromInt(v), km);
}
