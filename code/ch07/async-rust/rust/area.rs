use std::cell::Cell;
use std::future::Future;
use std::pin::Pin;
use std::task::{Context, Poll, Waker};

// ANCHOR: port
/// A place where the outside world puts a number.
pub struct Port {
    pub value: Cell<Option<u32>>,
}

impl Future for &Port {
    type Output = u32;
    fn poll(self: Pin<&mut Self>, _: &mut Context) -> Poll<u32> {
        match self.value.take() {
            Some(v) => Poll::Ready(v),
            None => Poll::Pending,
        }
    }
}
// ANCHOR_END: port

// ANCHOR: area
pub async fn area(port: &Port) -> u32 {
    let width = port.await;
    let height = port.await;
    width.wrapping_mul(height)
}
// ANCHOR_END: area

/// The object on the heap, behind a pointer that hides its type.
#[no_mangle]
pub fn start<'a>(port: &'a Port) -> Pin<Box<dyn Future<Output = u32> + 'a>> {
    Box::pin(area(port))
}

// ANCHOR: run
/// Poll until the result is there. The numbers arrive after some rounds.
pub fn run(width: u32, height: u32, wait: u32) -> (u32, u32) {
    let port = Port { value: Cell::new(None) };
    let mut task = Box::pin(area(&port));
    let mut cx = Context::from_waker(Waker::noop());
    for round in 1.. {
        if round == wait {
            port.value.set(Some(width));
        } else if round == 2 * wait {
            port.value.set(Some(height));
        }
        if let Poll::Ready(result) = task.as_mut().poll(&mut cx) {
            return (result, round);
        }
    }
    unreachable!()
}
// ANCHOR_END: run

#[no_mangle]
pub extern "C" fn area_rs(width: u32, height: u32, wait: u32) -> u32 {
    let (result, rounds) = run(width, height, wait);
    if rounds == 2 * wait { result } else { !result }
}

#[no_mangle]
pub extern "C" fn area_size() -> usize {
    let port = Port { value: Cell::new(None) };
    let task = area(&port);
    std::mem::size_of_val(&task)
}
