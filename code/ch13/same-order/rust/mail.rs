use std::sync::atomic::{AtomicI32, Ordering::*};

// ANCHOR: mail
#[no_mangle]
pub extern "C" fn put_rs(price: &AtomicI32, ready: &AtomicI32, p: i32) {
    price.store(p, Relaxed);
    ready.store(1, Release);
}

#[no_mangle]
pub extern "C" fn look_rs(price: &AtomicI32, ready: &AtomicI32) -> i32 {
    if ready.load(Acquire) == 0 {
        return -1;
    }
    price.load(Relaxed)
}
// ANCHOR_END: mail
