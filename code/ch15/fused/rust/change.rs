#[no_mangle]
pub extern "C" fn change_rs(pieces: f64, price: f64, paid: f64) -> f64 {
    paid - pieces * price
}
