fn divide(row: &mut [f32], by: &f32) {
    for x in row {
        *x /= *by;
    }
}

// ANCHOR: call
pub fn normalize(row: &mut [f32]) {
    divide(row, &row[0]);
}
// ANCHOR_END: call
