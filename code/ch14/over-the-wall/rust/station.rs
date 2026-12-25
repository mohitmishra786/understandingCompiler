// ANCHOR: warmest
#[inline(never)]
pub fn warmest(raw: &[i32]) -> i32 {
    raw.iter().map(|&r| sensor::celsius(r)).max().unwrap_or(-64)
}

#[inline(never)]
pub fn warmest_checked(raw: &[i32]) -> i32 {
    raw.iter().map(|&r| sensor::celsius_checked(r)).max().unwrap_or(-64)
}
// ANCHOR_END: warmest

fn main() {
    let raw = std::hint::black_box([512, 700, 688, 530]);
    println!("{} {}", warmest(&raw), warmest_checked(&raw));
}
