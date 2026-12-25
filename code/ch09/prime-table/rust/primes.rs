// ANCHOR: table
const fn make_table() -> [bool; 256] {
    let mut prime = [false; 256];
    let mut n = 2;
    while n < 256 {
        prime[n] = true;
        let mut d = 2;
        while d * d <= n {
            if n % d == 0 {
                prime[n] = false;
            }
            d += 1;
        }
        n += 1;
    }
    prime
}

static PRIMES: [bool; 256] = make_table();

#[no_mangle]
pub extern "C" fn prime_rs(n: u8) -> bool {
    PRIMES[n as usize]
}
// ANCHOR_END: table
