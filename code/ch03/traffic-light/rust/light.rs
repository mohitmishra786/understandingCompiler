// ANCHOR: light
#[repr(C)]
#[derive(Clone, Copy)]
pub enum Light {
    Red,
    RedYellow,
    Green,
    Yellow,
}

#[no_mangle]
pub extern "C" fn seconds_rs(light: Light) -> i32 {
    match light {
        Light::Red => 30,
        Light::RedYellow => 2,
        Light::Green => 25,
        Light::Yellow => 3,
    }
}
// ANCHOR_END: light
