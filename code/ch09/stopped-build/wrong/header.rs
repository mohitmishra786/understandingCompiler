#[repr(C)]
pub struct Header {
    kind: u16,
    length: u32,
}
const _: () =
    assert!(size_of::<Header>() == 6, "the format has 6 bytes");
