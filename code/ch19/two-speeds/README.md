# Equal parts for unequal cores

## Question

Two of four threads run three times as slowly as the others. What happens if each thread gets a
quarter of the work?

## Hint

The program is ready when the last thread is ready.

## Explanation

With equal parts the fast threads wait for the slow ones. In the other version a thread that is
ready takes the next piece. The fast threads then do more pieces, and all of them finish at nearly
the same time.

The program only imitates slow cores: two of the threads do three times as much work for each
piece. It needs no special processor.

## Answer

Everybody waits for the slow threads. Give out the work in small pieces instead.
