# An addition after the call

## Question

`digit_sum` adds something to the result of the inner call. So the call is not the
last thing it does. Can it still become a loop?

## Hint

Start the sum at the other end: keep a total and add each digit when you see it.

## Explanation

The additions wait on the stack until the last call returns, and are then done
from the inside to the outside. For whole numbers the order of additions does not
matter. So the compiler may do each addition at once and carry the total in a
register. Then nothing is left to do after the call, and it becomes a jump.

`weight` does the same with floats. Their order matters, the compiler may not
change it, and the frames remain.

## Answer

Yes, if the operation may be done in another order.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUe1qwzAMfBVhGKSbzeIMtpEtz7AHaEoJjpMZXDn4YwsLffc5TZtmbX9M%2FiOdT7pDGoiTzimDjuTrgaia5JwSXWEbqlaSnAhCiTPBirEI6FSLsoZatcpvXdglM4SrEocSIYZqIEF4B56uJmAMK32wCPg2QacS7iINHhYTER7Hzsjbl1jitea2sWYpTGHOvfGV%2Fp%2BRAzUKXxi6UJnM0DP74Hc212hTefiWqv30iYhb9DBB9z0Fhf56K0UBN8ykf03063QTxY5z%2B5hyGqUZ8KNyPIowu05pac%2BHI6Llz1n8Mp2fLkrYRwasQcO8lZJ9SeGNVT8SmPN1IfgL2dNTrxiPnj3x19sDFr1jGdAarZk2pnOLaZv4fgF427wk)
