use std::cmp::Ordering;

// ANCHOR: find
fn find(a: &[i32], key: i32) -> Option<usize> {
    let (mut low, mut high) = (0, a.len());
    while low < high {
        let middle = low + (high - low) / 2;
        match a[middle].cmp(&key) {
            Ordering::Equal => return Some(middle),
            Ordering::Less => low = middle + 1,
            Ordering::Greater => high = middle,
        }
    }
    None
}
// ANCHOR_END: find

#[no_mangle]
pub unsafe extern "C" fn find_rs(p: *const i32, size: usize, key: i32) -> i64 {
    find(std::slice::from_raw_parts(p, size), key).map_or(-1, |i| i as i64)
}
