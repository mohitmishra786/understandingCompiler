use std::thread;

// ANCHOR: count
#[derive(Default)]
#[repr(align(64))]
pub struct Tally([u64; 4]);

pub fn count(parts: &[&[u8]]) -> [u64; 4] {
    let mut tallies: Vec<Tally> = Vec::new();
    tallies.resize_with(parts.len(), Tally::default);
    thread::scope(|s| {
        for (part, tally) in parts.iter().zip(&mut tallies) {
            s.spawn(move || {
                for x in *part {
                    tally.0[(x & 3) as usize] += 1;
                }
            });
        }
    });
    let mut total = [0; 4];
    for t in &tallies {
        for k in 0..4 {
            total[k] += t.0[k];
        }
    }
    total
}
// ANCHOR_END: count

#[no_mangle]
pub unsafe extern "C" fn count_rs(x: *const u8, n: usize, out: &mut [u64; 4]) {
    let x = std::slice::from_raw_parts(x, n);
    let (a, b) = x.split_at(n / 2);
    *out = count(&[a, b]);
}
