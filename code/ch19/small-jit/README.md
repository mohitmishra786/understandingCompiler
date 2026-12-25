# A compiler in thirty lines

## Question

How can a program make a function and call it?

## Hint

A function is a row of bytes in memory that may be executed.

## Explanation

`interpret` does what a list of steps says, and it asks at each step which one it is. `translate`
asks only once. It writes one machine instruction for each step into memory. Then `allow` makes
the memory executable, and no longer writable, and returns its address as a function.

The bytes are different for x86-64 and Arm64, so there are two versions of `translate`. On Arm64
the processor must also be told that there are new instructions at this place.
`__builtin___clear_cache` does this.

## Answer

It writes the bytes of the instructions into memory, asks the system to make it executable, and
calls the address.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlk02P2jAQhv%2FKyJcN%2BWAbKm0rAodKvVZIvW72YJwhWA225XEWUMR%2Fr%2B2kRaDdVlWTQxzP43fG8zEwQiKpFbHl88Bkw5Zlzjqu2p63yJZMsJyR7q0IP48pfAGLQhoEScChk%2BRA74AcGgK35w7E3h9G0ApB9Yct2jmkj7UiZ3vhIghDgCxoU4FUbsIquFTgHWgTpDMoQFtI88ka9pT2LLbcyVeMmr0i2SpsoNOqDVJojUWXCH%2Bd4OrqMaU8uopx5nB78DSrauXOBhvc3ZnGuyZv8EHNWa6o4w7%2FwWO8eSp0g0FlymXKu04fkzegUWR7dkiBvyOs1ofkVcsm2NBnyqf2%2B2bzDdZQwmoF5ZNPaq1q5fP6VcMx1MftcSwb8bMPLAa7Pcfv%2FL%2ByWit457lPX62GEd75EidBQfqIP%2FhugNUo5pdZNoPhqnmrMTXFGm5LM6Nn%2BTKf%2Bul6lo7SiT0k0arNja7ghPCQPSzhBNn6dy9uLfIf1T1WRKz4G5ZGLH0fu4zL6eOT21sFJw%2F4HT9vQh%2BM7NBeZ5KJtnxaeJM2bhxWVmwWUJBr1qL8xC75L06E2V18LD%2F%2FAX7x70%2FipEdN)
