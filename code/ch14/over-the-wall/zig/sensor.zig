// ANCHOR: sensor
/// The sensor counts from 0 to 1023. Its zero is at minus 64 degrees.
pub fn celsius(raw: i32) i32 {
    return @divTrunc(raw, 8) - 64;
}
// ANCHOR_END: sensor
