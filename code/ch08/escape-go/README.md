# Who still knows the address?

## Question

In Go you never say where a variable lives. Who decides, and how?

## Hint

What happens to the address of the variable after the function has returned?

## Explanation

The compiler follows every address. In `manhattan` it is used and forgotten, so
the point does not even need memory. `mirrored` returns the address, so the
point has to outlive the function and is placed on the heap.

The size counts as well: a buffer of 64 bytes can be on the stack, and one of
100,000 cannot.

`go build -gcflags=-m` prints each decision.

## Answer

The compiler. A variable goes to the heap when its address may outlive the
function, or when it is too large.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUmFvgjAQ%2FSu3fjCgoOKMmyT%2Bh30XP1RWWCNcm1IyCfrfdy1uuiVzowkJ7969d7xezxrRNFJhw9Jtz%2BQrS5OIVRzLlpeCpaxULGKNak3uvjTPD4RDzSVmdGStlbGQsaK2GXOI7bQArSRaaKxpc9vDMYIOHHB2hNmsVCkSoZIoMixazEkO37i1HINPbugbemqwGtINjLxk78pOxRphW4PUeAz0lNCY3iFMLkDngS7M8HdLaYwy4vXGcTyMfTUdPGMn%2F811pO8IF%2FJIqvjjJ%2FZtUQjjRGt%2BEMF2t%2B%2BsiGC1DG90K4HBQNymuLs3fcVNKf5rkszd87fR5SokBuGgJ4ubm4kfI1iG8LCBJzidYPwVYBLBwuPBJS8C4sU5dKwhjHU4GQZee17yPMhTyhxlHmTs3SgsAdt6L0zG%2FKQ%2Bb9qq6Ysh0QqJpQ6%2BRhVayVzVWlbCXPeWlVWyWM2pprQdNpqx847OB182%2Ffc%3D)
