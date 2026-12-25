// ANCHOR: sensor
/// The sensor counts from 0 to 1023. Its zero is at minus 64 degrees.
pub fn celsius(raw: i32) -> i32 {
    raw / 8 - 64
}

/// The same, for a sensor that must be asked first whether it is awake.
pub fn celsius_checked(raw: i32) -> i32 {
    if raw < 0 {
        asleep(raw);
    }
    raw / 8 - 64
}
// ANCHOR_END: sensor

#[inline(never)]
fn asleep(raw: i32) {
    println!("no answer: {raw}");
}
