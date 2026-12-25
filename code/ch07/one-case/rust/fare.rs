// ANCHOR: fare
pub enum Vehicle {
    Bus,
    Train,
    Taxi,
}

pub fn fare(v: Vehicle, km: i32) -> i32 {
    match v {
        Vehicle::Bus => 3,
        Vehicle::Train => 2 + km / 10,
        Vehicle::Taxi => 4i32.wrapping_add(km.wrapping_mul(2)),
    }
}

#[no_mangle]
pub extern "C" fn taxi_rs(km: i32) -> i32 {
    fare(Vehicle::Taxi, km)
}
// ANCHOR_END: fare
