const fn make() -> [u32; SIZE] {
    let (mut t, mut x, mut i) = ([0u32; SIZE], 1u32, 0);
    while i < SIZE {
        x = x.wrapping_mul(1664525).wrapping_add(1013904223);
        t[i] = x;
        i += 1;
    }
    t
}
#[no_mangle]
pub static TABLE: [u32; SIZE] = make();
