// ANCHOR: divide
pub fn divide(row: &mut [f32], by: &f32) {
    for x in row {
        *x /= *by;
    }
}

pub fn normalize(row: &mut [f32]) {
    let first = row[0];
    divide(row, &first);
}
// ANCHOR_END: divide

#[no_mangle]
pub unsafe extern "C" fn normalize_rs(row: *mut f32, n: usize) {
    normalize(std::slice::from_raw_parts_mut(row, n));
}
