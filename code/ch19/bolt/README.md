# Change a program after it is linked

## Question

The program is finished, and then you learn which branches are rare. Do you have to build it again?

## Hint

`llvm-bolt` reads a program that keeps its relocations (`-Wl,--emit-relocs`).

## Explanation

BOLT builds a version of the program that counts, and runs it. Then it writes the program again
with the blocks in another order: the common way lies in one piece, and the rare blocks lie at the
end. `-dyno-stats` prints how many branches are taken with the old and with the new order, computed
from the counts.

## Answer

No. A tool can take the program apart and write it again in a better order.
