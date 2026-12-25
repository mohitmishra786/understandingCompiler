# One function at each level

## Question

What do `-O0`, `-O1`, `-O2`, `-O3`, `-Os` and `-Oz` make of one small loop?

## Hint

A loop can be short, or it can do several rounds at once. Which level wants which?

## Explanation

At `-O0` every variable lives on the stack, so that a debugger can change it. `-O1` keeps
the variables in registers. `-O2` does more work for speed, and `-O3` accepts much more
code for it: the loop is written once for several lanes and once for single days. `-Os`
and `-Oz` look for the shortest code.

`times.sh` prints the size of the function and its time for one day.

## Answer

The same result, with sizes and times that differ by a factor of three and more than ten.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkMFugzAMhl%2Fll08U6Aqd1Eps7BV22a30gEIKkcCpkqCpQn33JYDUnqY6h9i%2FP%2F%2BWPJGV1irNlorTRKqhIk%2Bpr7kd61ZSQYJSsno0IhS7GD%2BdxKB4dNJCX2BHtp1iCc2o%2Bx5NfbP4Va7DoI2E62qvMzrvEHDl3hDvKlbswijfIuFXO4Q6Xm3TuQpGm4qniuFj4QeUyD4W5aINoiCrWfTf5zzjsyTZLMw8eUG0Gp%2FUGV84ZE%2FdEME3KfGA1g1GutFwaHvhXrE%2FhNDDVfXSPI5Fos0Pe9%2FSV7dckbbfGbbWNaXIj3RP%2F%2BH2L3LvL3L2iTv79wezX5Jq)
