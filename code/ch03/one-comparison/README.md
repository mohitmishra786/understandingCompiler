# Two conditions, one comparison

## Question

`age >= 13 && age <= 19` has two comparisons. The listing has one. Which
number does it compare?

## Hint

Subtract 13 from every age. Which results belong to a teenager? What are the
results for ages below 13 as unsigned numbers?

## Explanation

After the subtraction the ages 13 to 19 are the numbers 0 to 6. Larger ages
give more than 6. Smaller ages give a negative number. Read as an unsigned
number, a negative one is larger than two billion, so it is more than 6 as
well.

One unsigned comparison with 6 therefore answers both questions.

Rust writes the range as `(13..=19).contains(&age)`, and the code is the same.

Go 1.26 depends on how you ask. For `return age >= 13 && age <= 19` it makes
two comparisons. If the same condition decides an `if`, as in `ticket`, it
joins them.

You will see this pattern in tests for digits, letters, array indexes and the
cases of a `switch`.

## Answer

It compares `age - 13` with 6, or with 7 for "below".

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9Um1vmzAQ%2FiuuJ0WgJBSD1iq05Et%2FwCZt3%2Boooo6hVuCMbCNNSvnv80vSwNaWL%2FjufM%2FL%2BU5Yc62FBI2L5xMWB1yQFW4raIaq4bjADK%2BwloNiLvgmgLXDgaNHbQ4vUrbJ65YCBXdEQu8N5xAJMMj2xhROFJD9FDeDApdD2xKRHC0WPni0weaBwkjBkjDZ9aLl6ioEs4bcZbYkexMU4vWPDK0td8nIPR534yrczGaS1aDNTPUzyH1n6y3fUeiHF8T%2FGG4VUfxEMarhIn2vdGQhCiTyLEbrLfK%2Bzi4ikidJSTZxwiSYSoCOFsHmp%2FoVIWma%2FmNgIjufyW7kVHRfsaMbUmeZ3IhF10tlrOS6MxS7zO1tIwuQAloBnEI9ALNGfrsncI32GZyLiwVqvnwG7%2BJjTCPYkZsppv8FUFF%2FAhjK76zf09TF40TIxqU8q6dxRqM4tDE52CUqSuSbaqk8ro09c7R2Y40fAhlygT8vlxdSq%2Bo6ifiSPeMulyEcP7x7U6Lo6jhGZem0TzD6CgSL7Cskv3pl9fhr8QRyPM8lmLB49%2BjtDd2cSUgez8LNO%2FR%2FwB4gQHtMV%2FrpKi1EFMsjxV8tX9OS7G6%2BfG71duNf31JLEw%3D%3D)
