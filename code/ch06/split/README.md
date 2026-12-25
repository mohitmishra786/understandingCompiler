# One loop that becomes two

## Question

Why would a compiler cut one loop into two?

## Hint

Is there a part that could be done in a better way if it were alone?

## Explanation

`reset` clears one array and copies another. Alone, the first part is `memset`
and the second is `memcpy`, and both compilers replace the loop with these two
calls. In `mixed` one part has a chain and the other one does not. At `-O3` GCC
splits the loop, so that the part without a chain can use vector instructions.

## Answer

Because one half may use a faster method that the other half would block.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdUmFLwzAQ%2FSvH%2BaXbUjEtOKmbf8EfsBbp0lgD3WUkqRRK%2F7vXVaximWDy4XHvXi55vPTotffGksfs0KOpMJMCm5Lqtqw1ZqhQoLetU2NxY0g1baVh50NlKNy%2BPeWU07s1FTjtdYiYTJOXAGsugzMqQCngN3kUOcG8FN8fFmSdgMZSDbTKqZ9OvFoH0YU0sIe7R4YdEMNms4J%2BnloeTHERzNRxojqGT3bIafgycDKdrqJ20cEC65YstP%2FwIP%2FyMD4YNrD9ZsVNHQaIQRawhpQV8octDk7Z09k02s3hoqrlfcItew5T6hg%2FJxBznnsltziIK7p0SafGz5Kk8uHK0IL3B75MuCU%3D)
