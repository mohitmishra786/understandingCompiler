// ANCHOR: traits
pub trait Tariff {
    fn price(&self, grams: i32) -> i32;
}

pub struct Letter;

impl Tariff for Letter {
    fn price(&self, grams: i32) -> i32 {
        if grams > 50 { 190 } else { 110 }
    }
}
// ANCHOR_END: traits

// ANCHOR: total
#[no_mangle]
#[inline(never)]
pub fn total_dyn(t: &dyn Tariff, weight: &[i32]) -> i32 {
    weight.iter().map(|&w| t.price(w)).sum()
}

pub fn total<T: Tariff>(t: &T, weight: &[i32]) -> i32 {
    weight.iter().map(|&w| t.price(w)).sum()
}
// ANCHOR_END: total

#[no_mangle]
pub unsafe extern "C" fn dyn_rs(weight: *const i32, n: usize) -> i32 {
    total_dyn(&Letter, std::slice::from_raw_parts(weight, n))
}

#[no_mangle]
pub unsafe extern "C" fn letters_rs(weight: *const i32, n: usize) -> i32 {
    total(&Letter, std::slice::from_raw_parts(weight, n))
}
