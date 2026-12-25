# A store that keeps a load in the loop

## Question

The factor `*k` stands in memory, and no line of the loop changes it. Why does
the C compiler load it in every round?

## Hint

What if `k` is the address of one of the elements?

## Explanation

The caller may pass an address inside the array. Then the store changes the
factor in the middle of the loop, and the rounds after it have to use the new
value. The compiler has to be right in this case too.

`restrict` is a promise that this does not happen. In Rust the types say it: a
reference that may write is the only way to its data. In C++, a store through
`unsigned char` may change any object, even the pointers inside the vector.

## Answer

Because a store might have changed it, and nothing in the source excludes that.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlVMtu4jAU%2FZUrV0IhCRSCNDNKoZt%2BwGxmR1DkcQxYDbblR0BTMd8%2B1wmUQGk3k42xfR%2FnnnPwG7HcWqGkJfnyjYiK5NOU1FRuPN1wkhNGUmKVNyxsHoRkta84zK2rhHTj7XMhC9koUYFltOaRx9NZVjqIdQq1khuQKTAs7%2BBy9Tos5FshAb%2B1MhC1cQIWMHnCZQ4SlyQZdhHh00uxgniBmU%2BFPF63LLVRO2H7rQ23zgjm4ILhUqv33eJ6z%2FtvgEgaUzstam4uxBK2mX7L8Epp1zFORj8zGK2lGjnD%2BajhzCkj%2FnAYIb8LNv1Ojuk5lwVRstn0x%2F0Cvdyw9dKouh7VSmnbq7Y618uuRU6S%2BzJ3VVuR%2BcFxI6EgLwWBln4hG25chMXzvAuce2nFRvIK2JaaZxg0N0S2sRZRIt09PptxOIuGt7Q2gdYF%2FA3rWfnHR%2Fi15RDwgNsrqDmueOBQvBT2W8G2ICzsjXCOSwQJLyns6CsHCh1KoLICwylO4Mb3Bosl35ddbHTySH%2Bunrcv4xnuPFbBTPickAgTNSSYd57mY%2FMArESE5RotEXV4umLpBxiX9tQ7hXFIlnXUCVYyat38C2ni56i7CFDe9blucIAca%2Fb0iHWSYIvDKaXiSD6H5ivP37d8a8gkySY9S86uLGm8dX1PruXphdE5DHbewdLPslUKr7jFX0Po2ewQVNfnkxb4IcAe7w3VWshNufN1hM%2FQaY7jSYyHpVTlDjHUfFVI7X8Hwumaw5VKZySlsQFMHMAgghRkDj74uAUVn4zTg9bh7%2F4CtWA8z9f4dJWG7ktNjbOIygWHyGEKg%2FaR%2FJRVM51OJpMbXgOXq%2BM%2F2kzb4Q%3D%3D)
