# Heavy parcels, sorted and mixed

## Question

A heavy parcel costs three times as much as a light one. The function does the
same work for each parcel. Why does the time change when the parcels are mixed?

## Hint

Which instruction has to know the weight before the next parcel can begin?

## Explanation

The processor starts the next round before the comparison of this round is
finished. To do that it has to guess whether the jump will be taken.

If nearly all parcels are light, the guess is nearly always right. If half of
them are heavy and the order is random, every second guess is wrong, and the
work that was started is thrown away. When the same parcels are sorted, the
guess is right again.

GCC and Clang avoid the jump if you let them. They compute both prices and
choose one with a conditional move. Then the time is the same for every order.
`bench.c` measures both versions, and `pattern.c` finds out how long a pattern
the processor can remember.

## Answer

The jump has to be guessed, and a wrong guess costs far more than the work.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUm1vmzAY%2FCsnT6ryAmogVTeRpV%2F6tVJ%2FQEAVpQ%2FEEtjINtG2KP99D7gkdM0mzV%2BM75474HxHYclaqZUVye4o5JtIokDUuaq6vCKRiEIEwurOFP2h1qpCaUhWezcrWOQglcOiMnljAwy0Cgaslo1081QdUwVeA%2BW0y2tssdp4sNQGs4GRA8rbdyjelss53oX9kiVmwyt2MsPD2RqT5a2XW6yfsMA4vMHtAnvKDz8TuL0hgpMNWX4mtEYWhMXtxYdqS39xPRt6%2FuQ3Q64zyk8xwyiHVeimlTWZS6CiqKL7mCndOp%2B0CJ9jhKXSoeOPCg9UOG3kL%2FKYLEPO9sAWPH0FmkprrdsL6xBa97Ytoq%2FiFPz%2Fyz9ri74J8Tr6dt3gmjYb1fGHHpnOummVvuyUfmmYrylLVdu9gn444jRT8ZgKlGrs2Yux%2FvIT3OzkOt4gWq1WWeBrkIChOcIHyPu7sTM1OTSdu9q3Gy6b8vc5rVgv8eC2d0qS0uhmVs03l5FzGbiO1VhDHLEeC4fTUCGG3o8f2zLo%2F9ESE%2FU%2F9kfQCB8xDXq4cNunnJ1%2BA%2F1vKZA%3D)
