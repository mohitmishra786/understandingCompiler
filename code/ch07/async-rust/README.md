# A function that can stop in the middle

## Question

`area` reads two numbers from a port that is often empty. How can it wait without
blocking everything else?

## Hint

Return, and remember where you were.

## Explanation

`by_hand.c` writes this down: a number for the place, and the values that are needed
later. Each call continues at the place where the last one stopped.

rustc makes the same thing from `async fn`. The compiled function starts with a
jump on a byte, one target for each `await`. The width is stored in the object
between two calls. The object has a fixed size, and nothing is allocated unless
you ask for it.

The object of rustc has 32 bytes, and the struct written by hand has 16. rustc
keeps the address of the port three times.

## Answer

It becomes a struct with a state and a function that moves it one step forward.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlVmFvIjcQ%2FSuTPYlb6LIJVGolB5DaSP3YRL2T%2BuGIkNk14N5ir2xvSIr4752xvZslR9WcipQE2%2BPxvDdvZnJMrLBWamUT9uWYyDJhkyypuNo2fCsSlpjGuiRLrG5MQevGCrCuZKwQVcXYHf6%2BXapud9O4xgjGfvN%2F%2Bye1VIw9SNXfc9x%2BZex4p5UTzy6DB11VGfzJvwpzQrulur6%2Bhl%2Bgrngh4LATRoDbCdCNs7LEHW2qEmpcAQfV7NfC5EtVN2v0bprCoT%2Fj4LhUgB%2FafuJVIxhQ0LP72iHsWfPjdLHIlupEz8l9XUEIHTbawKDvwL3UAu4bh%2B%2FBHPDebdjfKKgx7tSKasMAEc4GezT5hMtFBisGfhkxDmG88DD9w61r%2Buy5K3ZATnIfZu6QhnTYN6HPJ70X6dMQ5sENY38IXr7gTnZu97tW4tXoQahSqm3P5hS%2BniJyYofbF1UQHG4ET2uEzgIDPmiMt42lEg4OsnQ75IHMcn7g0t2%2BHu6E3O7cpVN%2FLT8YXqMetqt9U6XBeBgDoYx%2Fphyv%2FxKYQa18xneC1xmsxU6qEnNda4lsGjzi%2BBhKwYJEEVCGUAAfvii92qOEK%2FEYkCEm67hxs4980QL7yKHDRkn7VT%2FPyhcV0z%2FrJ3oBPwDe7NKFpl7PaUfUsB8%2BUQ6NcrLysRthm8qBtLQyIvfwglpRt8bIJwF8Q3As5haMblRp8y5w06jUs8YolCxyGxfErP%2FqYaR%2Bz696maL4EEeQcr8EGFPikJJQhnDqZY%2FkSpWJl86RDgLUN6bFMxpGeWMDMHq%2FOlAFp76O8RGt67S7RWXlIYJUMMnzvr7lJh7N5x7ZW%2B17NYXisMKlvhQ8NZ13L2kQFTaYvrMpjN7tMMrxzONZiIS7X3ohv1iRnrScW1S1S4e5bwqDwNA3ZWwEqkxBvJyFUC%2B8Gf80Cvkvdnxdiau01dq3OscMCPS6TO6WSVvIK2Pfq583JX4enCWEnRhbP8FFG3jLuT0nvS2BmJkjXLUb34fEyr%2BpI1Kk9PV%2FiTwKvKfreOgH017sGaM3VnqzQm%2FpgOwD8TgNC72vZYX12w3NxEwmNzc3eKb9XMGTZHwP47EoJa3n05vpJDk9nrJgPz0bskV%2Fwn6QqqgaHG8zDGWtdZXvFkRSnGl1gEgHsGlw%2BqI4rNwqUQbYtxBH5wg%2BYwH6FhS6Dc1N0Bu%2FQ14yypfvSdSckKEcRtf0DneywPKsJI4Q%2Fw5Zr5CpMu0HMcKW3L09chrpOXY6SK%2Fq8YLiG75qOop%2Bw1EFke1ohJno76IzGh7jRUAUNuNtDIB2Tj1KKImtGHAwUK937a0uwDeyDQokR%2FjjQQaJOVGnfbcjtD0HPfT0ft%2BVjhl7kDTmUzde%2BCi7xlBwrIwbdtZpkMOOeOR6gJdiu7vYTPoM%2Bn9Y4htI5eQWUA9oQCMJS3S786nuHp7858NtW3zvy7HC59AGjd2gc3M5yPYfqtO%2F5Pty4RXbyU%2FTN3U3hTHWzryY%2FEwl93j6B80bfWI%3D)
