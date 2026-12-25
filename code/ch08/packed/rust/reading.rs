// ANCHOR: reading
#[repr(C, packed)]
pub struct Reading {
    kind: u8,
    value: u32,
    battery: u16,
}

#[no_mangle]
pub extern "C" fn value_rs(r: &Reading) -> u32 {
    r.value
}
// ANCHOR_END: reading

#[no_mangle]
pub extern "C" fn others_rs(r: &Reading) -> u32 {
    r.kind as u32 + r.battery as u32
}
