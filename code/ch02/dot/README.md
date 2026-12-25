# One loop for all tools

## Question

A loop multiplies pairs of floats and adds the products. How many cycles does
one round take, and which instruction decides that?

## Hint

Each addition needs the sum of the round before. What must finish before the
next addition can start?

## Explanation

The loop loads `a[i]`, multiplies it by `b[i]`, adds the product to the sum,
and moves on. That is one multiplication and one addition in each round, plus
the instructions that count.

The multiplications do not depend on each other. The additions do, because
each one needs the previous sum. So the time of a round is the time of one
addition of floats, no matter how many instructions a processor can start at
once.

A compiler may not change the order of the additions, since each of them
rounds and another order may give another last digit. C, C++, Rust, Go and Zig
all keep this rule by default. GCC multiplies four pairs with one vector
instruction, but it adds the four products one after the other, in order. This
saves instructions and no time.

Go checks the index of `b` in each round, because nothing says that `b` is as
long as `a`.

The sum of an empty array is 0.0 in four of the languages. In Rust it is -0.0,
because `sum` starts with the number that changes nothing: `x + 0.0` is not
`x` when `x` is -0.0, and `x + -0.0` always is. The two zeros compare as
equal, but their bits differ.

`bench.c` measures the time for arrays of several lengths. `count.c` is a
program for `perf stat` and Cachegrind, which count what a whole program does.

## Answer

As many cycles as one addition of floats takes, for long arrays. The addition
decides it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdVW2Pm0YQ%2FitTolTs8XKAm1xFcvlSqV9bNR%2BNZa3xQlYHs2hZes7d%2Bb93doEzXCpLrT%2BYndmZ4ZlnXnj2etH3UmHv5dtnTx69PA29hmM98Fp4uVd6oderQZdWqBrFDRyV8UvyMDDKNzyElXwIoVFYk3JAwwp8LhDoN972Qwv3kHyadEqD74yl09Lj8%2BhHxyBgo5X9Wb%2FgHvhW7uAGDvSYQmhhBo32nhTnAglwqdpONkJfkvLKOv2Y0ZXqzJitF%2F2RQdSb432Z3nnncLYrbfLZJv31R%2BMKVTSgVk0TNUp1%2FcJ9NwfI1uwFwZK%2FdxLLZjgK%2BIxDK7QsvxRYoDgZQQkU3m%2BFB68U78uu%2B180z3yYY55LRKH3nVbHoTQ%2BBeAQjPYhkHsSJxW7xtoV0oIgSxZ5b1Z566E3q8ZB1zU8h5%2B31Sbb0dvnI4PoC9ABJvg8lkSHz%2BIn2fkHFre881%2F8Uwjf2QucqPTfWUy19pmDXeC7Lap9S69uxK7AbjjAgD2vBKxpdQD2urcYbiYaN5nDsRQdNzkMvXwSb5HZDByrfSNLkeeVVu1e88d9x7XpfT55sxCuWB1mK3aFdp2mSZK8IX5B9i8rsmu1pLrj5QPpoeUSLT%2By7ZQ2REPVmsKzmtvbWuWoJDYSRYHVgOVYHWIDtjvXXZuMwXSw6Rfmb67dCE5Kq7KzK0OqSX4PmuAI6i5nW5hpWE%2FTpFqlLZa5zOpUPfdyC9Vno68NijYi7QKkXZAl9hAEc2QHkq5b%2FiD8V7AhINH%2Bo270eeRoXMhRdLj%2FBTQFJ6yhQ0zLaArjy%2FfpHQW%2FiB%2BijM0eLjRl6kt4D2RHCVsLiGC2OY%2BP21v42vKmgcdvqhFA83%2BgklOrKEBlvkm7AXvQ1BpHcYxHH1lBrRzyuTzsk9P8dEFnAbBLBh1HWfpU6vhrpyUaH0PrEYKzW0Jyf9bwT2vXoF946qHwrrVl3aTZx3VbLpryw6opn2S97Epxcl04jSFd2jnc3uzWk7hWrGdxMYhTL%2BZO9%2BZbwrdJHDtPV8lXgcGL3SEvc4zFJ8UtlSnG%2Bb98U56S9C59M6Xwl2gE78XvnNKIKtVKE1WatyLqaOJoI1nGdud%2FALIaZZk%3D)
