# Down a tree, left or right

## Question

At each node of a tree of random numbers the path goes left or right, and nobody
can guess which way. So the version without a jump must be faster. Is it?

## Hint

What can the processor do while it waits for a node?

## Explanation

With a conditional move the address of the next node is known only after this
node has arrived. The loads wait for each other.

With a jump the processor guesses the direction and loads the next node at once.
Half of these guesses are right, and then the node is already on its way. In a
small tree all nodes are in the cache and this is worth little. In a large tree
each load is slow, and half of them are saved.

`bench.c` measures trees with 10 to 26 levels.

## Answer

For small trees yes, for large ones no.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UU1vgzAM%2FStWTsBgFUzaKrruL%2ByyW%2BkBJYZGYg5KQlsN9b%2FPfAgmbWtyiP3es%2F3k9MKhc9qQE%2FmhF1qJPI1FU1LdlTWKXEgRC2c6K4dkE8HHCUGedKMsEpgKyCgEDaVFyCAaIlJz9ADpI0SbgjpyuiZUoMyFAsnDPGjyEA3FMSy001%2BcDsw1LKgvCPgsrIY9pLsJvLADhEDD61gUwiwejq4guMLb6Oygj%2BHKjCx3WeztVg4bh%2F8oZ9Vteiz6ztKIMsLbkeazZTd23aCQdfqcMWVaP61WJO8ZJBWZxFvE5IzSG8vGJ0xXCS%2FlzC1Y%2FQf0s7Qxpl1ZD4nzai%2FTF3GL7w%2F%2FrZPDN2dP6faO%2BMj3G4g0pO8%3D)
