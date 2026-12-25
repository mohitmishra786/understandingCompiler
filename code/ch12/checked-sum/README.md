# What does a check cost?

## Question

A sum that notices when it does not fit. How much slower is it?

## Hint

The addition is still one instruction. What else has to happen in each round?

## Explanation

Each addition sets the overflow flag, and `jo` looks at it. The jump is always
predicted correctly. But the order of the additions matters now, since an overflow
in the middle counts. So the loop cannot be vectorized.

`sum_wide` adds in 64 bits and checks once at the end. That can be vectorized.

## Answer

The check itself is cheap. The lost vector instructions are not.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1Vd9v2zYQ%2FlduKhZIjqxYzpAWWhxg21Memg5rHwZYhqBIlE2EIgWSsrXY%2Ft93pKRacpMWW1E%2BSPxxvPvuu4%2Fk3lFEKSq4cqLl3qG5E4W%2Bw1K%2BrtM1cSInc3xHiVpmZvCG8ozVOYFbRkuqVbC5i3nMKdeg6tLN0I0GM5o0PjDB18C9mO9jDtisFSxg9ms7LoQE1xpRO4u%2FW%2BD4u7z0WgvTFFwuoFnSVbdLEl1LDgqHRxP7agJ%2F2SkFM6AF6A0xWCAXRAEXGgpqIQlIufkHMLmKefK7EMzYJdmGZE8kfxG7344lUTXT35sIYnOT5LGmTFOepHmeiC2RBRM7V%2Fk2Qx8ulDfYMUi3D9VhwTBqzEc44OOToSAtiW9iYtIKGNYYmUEG9E7AI2UMK37OxI7m5L%2FQYBe%2Fv6CnlFwM453ldf%2FwKXl%2F%2FwC3mDFcXOAHe3byt7%2FblFGfmSgryog8adjJ1uHNHJdEpVtxO9MPc5gqnS%2By8K1z9Hu7zGh9fh2%2B%2B9K44GJacykYmzIhKjXYvuodzEeHRdZKD89LVT9Cwe3ZaCK4WNLr%2BcqD6R1gBzoam4BqIl0vMFZeV8XTxs8CHTv4YKHe4vjuC0da%2FpMUguXuzIeDikwwlNb2ACronBn5uVuvj%2FZmyUVSYhqMrNrYNVdpQYA06JFD7PwROz0eqQyUSScU45pHUCv6TM4zMwkhY1GkGM1IFBVS4PZ0l1Sp1OgFd%2F4%2FCH0Wr0PxoVUVclbWds2CezRa79CVqc42I4a%2FibXfatpHURJXebC4G86%2BfEb7pmVNTjPHU%2FdBcGI8FSlTxG%2Fnj19RtwzD2Wx2ptiBKq9Hqnym66EoSVMJqXsucdGQuJysXqzooJzbVEKrpvMz3yxnQcBRmAcjMnO%2Bt6%2Fc1uPYO5lWPwTAz68heJnO51n4NjxjE18VRlJFPhoRTguBz920kHirTiuB9xSRA7p%2FGdG9FqMrIM2ecB7lRrl9K0vLgIt9HTtFiZ%2B2i3rcmL5nb%2FGrtYg4BmKUo2SKmmftLQLLFUY3cnYVdL29cWB4SHzYQrQAiWAINO1CrNuKmL6pge4Z6UpifRt0bucJHw0Tqgu0D33AglwfPfhpATdwOIxWDergfdrcm5EPYWvWzlJuZ3sYVcpp5sbOTtqHoy5jx%2FsMCokI%2FpTok3E0EU927dWCrVk4vxnr35RjdfwXEYPFHw%3D%3D)
