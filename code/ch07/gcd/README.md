# A recursion that ends with itself

## Question

`gcd` calls itself. How deep does the stack become?

## Hint

After the inner call returns, what is left to do with `a` and `b`?

## Explanation

Nothing is left to do. So the frame of the caller is not needed while the inner
call runs, and neither is its return address: the inner call can return directly
to the first caller. A call that needs no new return address is a jump. The
function jumps to itself, and that is a loop.

GCC, Clang and rustc do this at `-O2`. Go 1.26.12 keeps the call. It puts one copy
of the function into itself, so that every second call disappears, and it gives
the stack more room when it is full.

## Answer

One frame in C and Rust. In Go one frame for each two steps.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kdtOhDAQhl9lrDGBpGso6J7MeuMD6L3dmFJY0ggt6UFNVt7dlpO7RoWEaf8ZpvP9PSJTGiOUNGj7fESiQFuCUc1k5VhVoi3iCCOjnOZh46QRlSwLqHgRzRuGYV7nMZVHKsE%2F4gBRDrsdJPEghEeX1mkJ7G6Qxm1ol2NgcOUb%2BFRHpT%2BWq6YVdam%2FR0O8IsvUp1Rrh5nR4jGFhbHFjpMV6vBUxwNCmpH1P8X7qTw9I9bO2FPoy2epXhqfr8s9la3LofywpZ%2BaogeK4NCP%2F6JNxLbgshRD3scYFvchwrcdgxuT8Isd3RDGfrMj%2FxiiCUmS5AfkCVp2hlapU7CW8VevQ8OEpP4VTau09ViHxlIUlIOTvL8cf8U5OCFt4BpiwKD2jIpaaieisOvC58cVX404Y%2FNwdhTPvULVzRpDtozhYgckhc%2FPXiQrDLeDNkkJhk2vbOaidbbMCNkkGQZCshu%2FIKtk%2FGucr2VS8Iiid61kBYV4E0ZpiuJ5Xg9%2F%2FaQ9Yi19mXrtc3%2F6X9UkXZ77H9zfd1%2FcYweU)
