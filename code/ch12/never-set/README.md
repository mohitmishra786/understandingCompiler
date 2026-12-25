# A number that nobody has set

## Question

`bonus` sets `dollars` only for more than 10 years. What does it return for 5?

## Hint

The compiler may choose the value. Which one is the cheapest?

## Explanation

Reading a local variable that was never set is undefined in C. The only value that
the variable can have is 500, so GCC 16.2 and Clang 23.1.8 return 500 in every case
and remove the question.

Clang warns about it with `-Wall`. GCC 16.2 does not warn here, because the
question is gone before the warning looks for it. With the option
`-ftrivial-auto-var-init=zero` Clang fills such a variable with 0, and then the
function returns 0 for 5 years.

## Answer

500.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlj9sKwjAMhl%2Bl5EphhXXigcl8BR%2FAeVG7bhRqOnoQdOzdbd3E3ZvcJH8%2B%2FiQDOOmcMuigvAygGihZBppjF3gnoQQBGTgTrEiNQk9uBoNbpeopuXXrGocaSYwkNUbrKB5npSWrD0ROhOXrSUwxY6Qi2zyfYSt9sLhwGGuMu4W590pL%2B7sPRMd2RRyZ3k%2BHAz0XhDrfVILtYcy%2BnEh%2FFBt2%2BBNuvVUPxTXlwRv64JYqVL56SWsWTteYbwofaU4%3D)
