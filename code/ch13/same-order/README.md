# One message in four languages

## Question

Write the message with release and acquire in C++, Rust, Zig and Go. Which language
gives you no choice?

## Hint

Look for the names of the orders in the source.

## Explanation

C++, Rust and Zig 0.17.1 have the same orders with almost the same names. Zig calls
the relaxed one `.monotonic`. The listings are the same as in C.

In Go each atomic operation has the strongest order. On x86-64 a store is an `xchg`
there.

## Answer

Go.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdVW1P2zAQ%2FivGSChpk5KUjUmBoqFpk5AmMbGPBFVZ4kYWiZ05DgKq%2FPf5tXXappvGh%2BKXOz%2FP3XN3WcMWtS2mpIXJ4xriAiZxAKuMlF1WIpjAfDqFAWxpx3K5PcUkr7oCgeuM0xrnNylJScszjnPwQnEBmo57LS%2BSRN9fY8JvwFnDcI4CsH%2FBUFa8BUBsQOOnZJ0SIP6U%2BazllCGvMW41qil7W1JWILZkqMpeUeFfaXv1irGPR%2BxR1iJp3zuMJWxF6bOXiwRwMMp77FrhbmnjFfBONJeKZoW3zyPLf3eYId%2FXDpo77xgBYbyJRe11CkaeccJX4aBXjoRPCr%2BkcCPDMm%2BafSkmY1JMRqQQelofa9IcBrbZ%2FC%2FgLaJJgNJliGxgRT3mtG5whdi2amEZX87FDW24rmYYCqSFKN95BML7Oeyf%2BkCbzgcFzrqWuxXetUhzbN9IbpkmyfpWLe4u5gG4lyJgUibJpL%2BSaTh9JHRZizcr9JSSpvsFBolZEaUHaz0VTgLOnMdUZMOjJgH4Yu6Dw93wcLT2H3Yq%2Fe%2FUlGT%2FyM0H4Y3kBrYV79T7ralusFiAyJocqvHeDUy52qCOCMziOIqiocT3jqwXA1nfcemqil4byrhVQlzacCfYCVRvbPpVI5koPus6%2BKnSrK10ZQpBZjUllFOCc6vJvrXpHCHQbHcWbakpJVxueu4MGG6O%2FB0dPAP6XabTxZxlriz%2B2MDZczcBDqMbVec9ij%2FFO%2BLYYvyWCcrhSjzPwxXLahQ2VLQ%2BYo56HwbqldQVr8nyZ3EO6gwTmTFcq4x5Ys1TuKrFj17S1q5k857riOSRL93Oz0uaEIFcYYJSsupIrsabCVSlC0y00%2ByOcJUEOdVML6ZcF6yWVc7IlOvq1yexbxQ9BKTG2TiSr3E0zKarlBjbdhKB8Y16cttrCs4HQ3sYHgpYJs0z%2FFeUAQyShQbzIv9KbK%2BB7KtILKdTi%2FKSMTAg63LVJiVVybOfSPsl%2FxhFU%2BxbEy7BVOhDO2Mg%2BUgjEWAYW2ztd8yt1%2F9EmqTlyUKDbv1FRcx%2BiAHNK%2BKlUL2QwkAaB2LsYQIY7UghjyzTlNN29vUVcyXiBkP9DF%2Bjzyk8NqXKKp5fDqeUrPKn%2Fg98GCaT)
