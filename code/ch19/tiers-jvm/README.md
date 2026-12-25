# The same function in the JVM

## Question

Who runs a Java method that nobody has translated yet?

## Hint

Start the program with `-XX:+PrintCompilation`, and then with `-Xint`.

## Explanation

At first an interpreter reads the bytecode. After some hundred calls a fast compiler (C1)
translates the method and adds counters. After some thousand calls a slower compiler (C2)
translates it again with the numbers from the counters. The version of C1 is then not used any
more. With `-Xint` the interpreter does all the work.

The counters and limits belong to Java 25. `java -XX:+PrintFlagsFinal -version` prints them.

## Answer

An interpreter. Two compilers follow for the methods that are called often.
