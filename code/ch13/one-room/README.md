# Two people in one room

## Question

Each thread stores into its own mark and then reads the mark of the other one. The
instructions stand in the right order. Can both read 0?

## Hint

A store takes its time until it reaches the cache. Does the next load wait for it?

## Explanation

The processor puts a store into a queue and goes on with the load. So the load can
be finished before the other core sees the store. This happens on x86-64 and on
Arm64.

With `memory_order_seq_cst` GCC uses `xchg` on x86-64, and this instruction waits
until the store has left the queue. Release and acquire are not enough: C promises
nothing here, and on x86-64 both threads still walk in.

`meet.c` lets two threads try it a million times.

## Answer

Yes, on both kinds of processor.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlVGFP2zAQ%2FSsnI01tlQIpE5vKisQv2JdJ%2B0BRdDjX5IRjd7YjqCr%2B%2B%2BykhaI26VgT5YN953fv3nNuLRw5x0Y7Mb1fC87FNE2EQl3UWJCYCikS4UxtZVycsZaqzgl%2BOJ%2BjNxXL8%2FJ2rj%2FsPxqjmt25dt7W0oM1poI1XIyAUJZQoX2CEh0gyLAmUKwJzALYOzDPGkYXcw3hye4UFxrd4PrrENpyGWsPihb%2Bpj%2FFclHGnNfwRULNmYy0J%2BsGu7RGw6RNPhw8cDyz2IuwHz8E4mQ%2FyF78JgoaJPyN6glYJ4A6B%2BdxBbwAbR5NvgJSjoAd%2BJIsnTc69jdvh3O9bpXciOe8sZTRy1KxZD%2F4Yse38XQCaQIVVcauMmNzspklhS%2BUDzdGWPK11VsUZTD%2FCNI01wEBsxlcRrNiiw3hbkf%2BifGm2ImU276PMw6m%2FAq32GFF8My%2BDMCKMDgRHUL5p%2BYuM%2Fauyml%2BxKKn%2BLHhesSP%2FyPdbclnWB%2BwpJt03%2B%2FWwXlX325O7w0dk%2BozZbcKHakb2e2WDfNZmmrJKtR7m%2BFCFun1JITM0rfDXYx%2FTmAcxvNMpt%2FEa7LNk3HWT67S7z3JD%2BH9C4iaKSU%3D)
