# Two shifts that are one rotation

## Question

`x << 7 | x >> 25` moves the bits to the left, and those that fall out come back
on the right. C has no operator for this. Does the instruction `rol` appear
anyway?

## Hint

7 + 25 = 32. What would be wrong with 7 and 24?

## Explanation

The first shift puts bit n into place n + 7 and drops the upper seven bits. The
second shift brings exactly these seven to the places 0 to 6. No place gets two
bits, and no bit is lost. This is a rotation, and compilers look for the
pattern.

With `+` or `^` in place of `|` nothing changes, because the two parts have no
place in common.

If the number of places is a variable, a shift by 32 must be avoided, since C
does not define it. `x >> (-places & 31)` works for 0 too: both shifts are then
by 0. Rust, Go and Zig have a function in their libraries for it.

With 24 in place of 25, eight bits come back and one place gets two of them. That
is no rotation, and the compiler writes two shifts and an OR.

## Answer

Yes, if the two numbers add up to the width.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVU21r2zAQ%2Fis3DYa8xqlfuqSkaRgM9mmw0X2ssqA6sitqS8aWmWmX%2F76TZSdOlwbmD9addPfo7p5HL6QWdS21qsni%2FoXILVmEE5JzlTU8E2RBEjIhtW6qxDrvpUryZitgWZutVGb6uGKKqQbNONoYqLThRtC9306gUbXMlNhCmfNE1B5TL0wBfpUwTaWgheUSqDuEDxCHHvzBzdUKqD%2FevWFqd%2BKuzXx022nw%2BQAYfXoTZNPq6hwQdUge%2FLJmh%2FVvRTwvdG3%2Bo54rB4ETTnRRylxUBxZIkoWzCI90aRw9xP8egY%2BDv03COdlNhrjEshXF4fWZ4PUQHh2RWzW1OeL3XulNgee5WDNVNg8gWiOwcEa%2BMAKpGgZW1bRdQBNHk57XzvHAX9kV%2Bq7baR%2Bei9TQvQDebLkKwyAIXrUxKj4%2BKj7T49JLnjzhPhRcKsuKLEpdGaBoG0bSAn%2FOLLh5vHyQprYbng29vMz0QmmpcqkEU2mjkkHJLTg2hzYBPa%2Ffs10y0zNrAad3XdI3bDaOaDuBccc9ri2Pei61hcVtj0WD9jrovtCWZFJdDTdiTHAzOEuYXQ3OxYWDYeY3V8bGtc61ybLPk5jiwtE%2BZPQ5t2CXjxFcdMZqFYfufOcWme4Hse8G3rmsA1TJlUwojnj6s6ywnYFpb4TV%2FWzIDxuRK8qIfmLknBqyPIxmx2oYaeHqSAvPMhuLIcFwA6h%2B7PCzUwJeiD7eeGO5EG2njoOgEeC0okdy7qlGmKkVkRV3TruMw3TOvejnIJyHr9QNdyIXvBZfORbsp7qQxk8rXgi%2FREHi27Mtr3d%2FAVMd21s%3D)
