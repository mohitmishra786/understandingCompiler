# One table in five languages

## Question

A table says for each byte whether it is a prime number. Who computes it, and
when?

## Hint

Look for the function that fills the table in the finished program.

## Explanation

C++, Rust and Zig can run an ordinary function in the compiler. The 256 bytes
are in the file, and the function that made them is not.

C has no such functions. Somebody has to call `fill_primes` before the first
use. Go runs `makeTable` when the program starts, before `main`, and nobody can
forget it.

## Answer

In C++, Rust and Zig the compiler, once. In C and Go the program, at each start.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrVVm1v2zYQ%2FitXFQWkOC%2BS16SFHAdFiw7Yh2Ft12%2BWYdASbROmSUGkujap%2FnuPpGRRtufl6wgkkngvvLvn8R2fAkWVYlKoIJ09BawI0uQy4ESsa7KmQRrko1FwGShZV7n5fMlEzuuCwj2pKvLjIROZyNFa0%2B9lBUoXaWoF90sp%2BSWMb%2B8eYEe2dKHJktMwysRTJgDXadWyYjv61EyczkpWEDKhQcAUxhN83Bs1fBmNImgdmWXNZmKOarqq6aSX7F0UzkUBF%2Fh3PwWB7%2Bil1zSLrSAU8MooTyE%2BEB4ctCJcdSc17lFRXVfCKaGkGRaH1Fo6mUJzvyioS79riqZZ8CELwBTEaS7ysgxrodha0ALyDalAYOaDkxTGMzEhIE653JWM06pHM1gnd2OUyFI7lIOrv8ZwheWfIrTjOGjmzaVTHQ%2BAr2qlfeRtIrASg8jh6gFmJtyJAWbeYcKphl2tXXyY7MwVy%2BpMhioOWrf3zwZj71B%2BHr6dm8Jz07vq0fa9tUj3QB8KzyDdrWb4WcBoComn48mFL2v3rfeWIUoTzXL49OWPPz%2F%2BnQ7KeUSTTLycCbnYIUyczjNR1ksYUGfVkmJRqVCkUL%2B1EFlCtUm6c2YCiIJasUfj5l%2FJUyVJHMcH9PEo89uAMo9s7TOm5crXliozk5IfyTdksw029WRTeKdKTnRoqx75nWB8fY1qEfwUP59HDnNAkbosT%2FIj7AkSQWo%2BDVTRCbL4beEcN5rnNYS%2BDyz5Nu3Oe6eo%2FviN8PcVEfnmcy01CZN4gQh0dVhWlGwhRSO%2FtMa1JQf2GVnpngQISMcCv%2FBH3eMMAx7j5E1yQAD4Qjkliv5OsEX0ZHg9IMNa%2BlwoSb7FfYyaCRMp29lIs2C101lgdvZs6Lrj125iZGJVi3zApdB1lj1tLGSZNjQRkB4NCyfN9AFV3KYxKlqj4sIbDp1Vpk23eNX3Crc5cGd50Eka92If9p9f8JYGNzdrmQrJBGeCthky9cloINdqHFl70I7wgsYrChNhm30uaxx0mEg8qEV8uhaYU3eePS0UUdQnZ32NRoeJoJE75cUUbl%2Fvy0oEy0MriPaqCOw1uheaizAL5DYLojM0W%2FNkfDdsNB6zbodXktMXEhxppl7Xmwevq%2FajdNYOH2SaZAWsGOcLV9HQbERwcwFK7uhSFj9gg80Rp3VOOAe9YQrVK%2FzVXtzs7y%2F%2Fp7uJpYt%2FqTi6UuzT8qn2H50hP3OzSN4Y9ObNLyDDMlY%3D)
