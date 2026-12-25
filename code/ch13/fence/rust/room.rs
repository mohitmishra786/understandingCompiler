use std::sync::atomic::{fence, AtomicI32, Ordering::*};

// ANCHOR: fence
#[no_mangle]
pub extern "C" fn enter_rs(mine: &AtomicI32, other: &AtomicI32) -> bool {
    mine.store(1, Relaxed);
    fence(SeqCst);
    other.load(Relaxed) == 0
}
// ANCHOR_END: fence
