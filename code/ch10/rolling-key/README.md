# A key that waits for every letter

## Question

A key is computed from the letters of a text, and spaces are skipped. Is the
version without a jump faster?

## Hint

What does the next round need from this one?

## Explanation

Each round needs the key of the round before. With a conditional move the
multiplication by 31 is always part of this chain, also for a space whose result
is thrown away. With a jump that is guessed correctly, a space adds nothing to
the chain, because the processor goes on with the old key at once.

So the jump wins for a text with few letters and loses for a random one. Run
`bench.c` and compare the two texts.

## Answer

Only if the jump cannot be guessed. Otherwise the longer chain costs more.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9Uf1KwzAQf5Xz%2Flm3NmA7UOnsM%2FgA65CSpjUY70qSjmnZu5us4goOL5Ajv4%2B7XDKhU85pJoflfkLdYplnaBrqx6ZXWKLEDB2PVsbDSE73pFp4V5%2Bv3CUy%2BDz8ovKtsbA5ZWCYeqB1TVNNEGLpgwry3Qx3bCG5aHVA73chPQOFlKbrWRFDd5Cc9voAdxWsYLVgYswV476BbQ4pROlPfav8aCmSATjXFEaR%2FDFoo%2Bx1XJR9%2FlAEigc%2FvwOKlwJERyy8VUoclfRs9ZeaMd2JMPYxlAjqG9DSapiHK%2BtBON9WMn%2FEc%2FZ%2F8786Gf%2Bk2OZPt286kmVjLg3dwn4I6xsSY5aQ)
