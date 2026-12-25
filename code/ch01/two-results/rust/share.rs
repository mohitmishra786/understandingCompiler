// ANCHOR: share
#[repr(C)]
pub struct Share {
    each: i64,
    rest: i64,
}

#[no_mangle]
pub extern "C" fn share_out_rs(things: i64, people: i64) -> Share {
    Share { each: things / people, rest: things % people }
}
// ANCHOR_END: share
