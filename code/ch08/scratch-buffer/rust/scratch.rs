// ANCHOR: boxed
struct Span {
    from: i32,
    to: i32,
}

#[no_mangle]
pub extern "C" fn length_rs(from: i32, to: i32) -> i32 {
    let s = Box::new(Span { from, to });
    s.to.wrapping_sub(s.from)
}
// ANCHOR_END: boxed
