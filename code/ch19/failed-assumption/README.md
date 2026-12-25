# An assumption that fails

## Question

The compiler has seen only small whole numbers, and only one class. What happens when that changes?

## Hint

Run `total.js` with `--trace-deopt`, and `Shop.java` with `-XX:+PrintCompilation`.

## Explanation

In `total.js` the machine code checks after each addition that the sum still fits into 32 bits. With
large prices the check fails in the middle of the loop. V8 rebuilds the state of the interpreter from
the registers and goes on there. Later it translates the function again.

The array with 2.5 fails at another check, in front of the loop. V8 stores an array of whole numbers
in another way than an array with fractions, and the code knew only the first one.

In `Shop.java` the machine code has no check. There is only one class that `price` can belong to,
so the JVM uses its body directly, and writes down that this code depends on it. When the second
class is loaded, the JVM marks the code as not usable, before the class has done anything.

## Answer

The machine code is given up, the interpreter goes on at the same place, and a new translation
knows more.
