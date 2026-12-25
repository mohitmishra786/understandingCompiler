use std::sync::atomic::{AtomicI32, Ordering::Relaxed};

// ANCHOR: score
#[no_mangle]
pub extern "C" fn note_rs(best: &AtomicI32, score: i32) {
    best.fetch_max(score, Relaxed);
}
// ANCHOR_END: score
