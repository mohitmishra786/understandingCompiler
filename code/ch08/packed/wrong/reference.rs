#[repr(C, packed)]
pub struct Reading {
    kind: u8,
    value: u32,
}

// ANCHOR: reference
pub fn value(r: &Reading) -> &u32 {
    &r.value
}
// ANCHOR_END: reference
