// rustc 1.100.1, arm64-lse
// rustc --crate-type=lib --emit=asm -O -C target-cpu=neoverse-n1 \
//   rust/score.rs
note_rs:
    ldsmax  w1, w8, [x0]
    ret
