# A jump that you can rely on

## Question

Each step of this small calculator ends by calling the next one. A program with two
million steps would need two million frames. How do you make sure that it does
not?

## Hint

The compiler may turn such a call into a jump. It does not have to, and without
optimization it does not.

## Explanation

`musttail` changes a hope into a rule. The compiler has to use a jump at every
level, and it reports an error when it cannot. The call must then be the last
thing, and the two functions must have the same kind of parameters.

Each step loads the number of the next one, looks up its address in a table and
jumps there. No step returns except `stop`, and it returns to the caller of
`calculate`.

## Answer

Write `__attribute__((musttail))` in front of the `return`. GCC 16.2 and Clang
23.1.8 both know it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVU1Fr2zAQ%2FiuH9mK77lpnsI2UPIy1D3tZBwtsUIegSKotcCQjnTuCyX%2FfSUqCV9aS2mBb1nfffffpbmReea%2Bt8Wz%2BMDIt2bwqWcdNM%2FBGsTkTrGTeDk6EhTLDFkb4ubz%2FUcKX29sSlr%2B%2Bfb2D%2FU1tOmsaELwTQ8dRZYIoEQbjdWOUBNFyB4WwUuWErQ3ueiXVI8Qoj6p%2FOaBMoCfeDTHYI0ctYhBwKUvAP1oQyqPtn20XiTR8%2B4cVLGAMoHISto9q3pEUbRR8v%2Fu9zFLOlA7qujZA13rNEZ3eDKjW6yzbDh6R6y7PwSkcnDnkKGJ0vsrSGy6gOlKFPAdtsR7ScGbNtRmTiLiEi0XC3MBVAdgq2OyQHqrVRsZ1LF170OiBDmyjiPQqMZwKnCojC%2FbP1UVz3qpvYt8MilfYwym8lTx7slrmsfD042B8hB2TkCPLlkq3dJgt98CNJUccdJpS2UfoueNbhcp56hcbHaKW7YJb3IB1UhvudiH8ffTs7KY%2Byfy3HcLeamL49cEOGipht73uSMlp8Jhoqo8z2rI9polkl%2FczuPQoF6L6xPblESfCgM4%2BVJ%2FPAf%2BH9HqCW9H9F7q9WnE%3D)
