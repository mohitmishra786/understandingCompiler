# A price that is not there yet

## Question

One thread stores a price and then a flag. Another one sees the flag and reads the
price. Can it read the old price?

## Hint

There are two threads, and each one could do its two steps in another order.

## Explanation

On x86-64 all other cores see the stores of a core in their order, and loads stay in
order as well. On Arm64 neither is guaranteed. There the reader can find the flag
set and the price empty.

A release store and an acquire load forbid it. On x86-64 they are the same `mov` as
before. On Arm64 they are `stlr` and `ldar`.

## Answer

On Arm64 yes, on x86-64 no. With release and acquire it is impossible on both.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrNVG1PwjAQ%2FitnTQyQARkaNKAk%2FgK%2F%2BE3M0rQHXOza2XYKIfx3WxgvmgEfjIldluXa5549d09zS%2BbQOTLascHLkpFkgzRhiutpyafIBkywhDlTWhGDS9JClRLh3nnJvclJdGajsR5r520pPOScFCyh2wLkYgYTQiVhxh1wEGEDQZFGMBMg78B8amh1xxrCyh4VTTV3jf5NEzbMGWkPhSWBw9MYi1wuAmYV3g9DEorSNw4FtRLYcTWTeJxZVMgdHocFrhgoY96%2BgwJB3My4eC%2FJ%2FmCIacdE5If0Y73cFFXV4byxmOG8UCTIN67y9mgNTKD65Jgbu8iMlWijej5H2Rye41i3JoH0eP4qCg5%2BPQdzql8ZC%2B0UaALaBLOie8LkCAv0nbVf9X3J9zWF1MZFJUoZLms11QpqbgjisuhLq4OSqsgqPkp7pk%2BrQ2Pq7f9fBkV9O%2BHbltfful%2B1vmL829aHIRLuUEEK7X7QMDFN%2B71wZAq%2FmUCs%2FdSDdpgtDyK9ZatkixNxIPWu07sT4NfwfAFFfqpV)
