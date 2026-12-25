# Every second, fourth, eighth number

## Question

A loop reads every number of a large array, then every second one, then every
fourth. When does a single read become expensive?

## Hint

Count how many numbers of a line are used.

## Explanation

With a step of 1, sixteen numbers of 4 bytes share the price of one line. With a
step of 2 only eight do. The price of a read doubles with the step, until every
read needs a line of its own. That is the case at a step of 16, and 16 times 4
bytes are 64.

Beyond that the price stays roughly the same, or changes for other reasons.

## Answer

When every read needs a new line, at 64 bytes from one to the next.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNplkN1uwjAMhV%2FF8hWMRqJFYlOhz7AHoGiqgqkiFbtKXMRW8e5Lf4AL7IujnJMvstNjoBCccMD80KM7YZ4m2FRcd1VNmKPFBIN03g6HRriG0F1%2B6Er%2Bd2EjpuBY4eOWwBjyrEGpXZbclwyxRktFqwYKWO8m8yweFmPiRjfKHniQVfHgYa6Jjf7t4I4z70k7z1MUrXvJcVQrl9Y15F%2FroK3TbRYjaXXaE813BubMYtQTmStZFe%2F%2BCEzQU2HTT7wnD9YOX5Ft0q%2F3B56Xj7H%2FAd%2BhZvk%3D)
