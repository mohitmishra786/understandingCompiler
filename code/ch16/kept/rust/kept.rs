use std::hint::black_box;

fn digits(mut n: u32) -> i32 {
    let mut count = 1;
    while n > 9 {
        n /= 10;
        count += 1;
    }
    count
}

// ANCHOR: hidden
#[no_mangle]
pub extern "C" fn hidden_rs(rounds: i32) {
    for _ in 0..rounds {
        black_box(digits(black_box(271828)));
    }
}
// ANCHOR_END: hidden

#[no_mangle]
pub extern "C" fn digits_rs(n: u32) -> i32 {
    digits(n)
}
