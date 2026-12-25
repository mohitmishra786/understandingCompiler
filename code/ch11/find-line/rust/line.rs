use std::arch::x86_64::*;

// ANCHOR: find
pub fn line_end(text: &[u8]) -> usize {
    let (pieces, rest) = text.as_chunks::<16>();
    for (at, piece) in pieces.iter().enumerate() {
        // SSE2 is part of every x86-64 processor
        let bits = unsafe {
            let wanted = _mm_set1_epi8(b'\n' as i8);
            let piece = _mm_loadu_si128(piece.as_ptr().cast());
            _mm_movemask_epi8(_mm_cmpeq_epi8(piece, wanted))
        };
        if bits != 0 {
            return at * 16 + bits.trailing_zeros() as usize;
        }
    }
    let done = pieces.len() * 16;
    done + rest.iter().position(|&c| c == b'\n').unwrap_or(rest.len())
}
// ANCHOR_END: find

#[no_mangle]
pub unsafe extern "C" fn line_end_rs(text: *const u8, n: usize) -> usize {
    line_end(std::slice::from_raw_parts(text, n))
}
