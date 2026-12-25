# What Go offers instead

## Question

Go has no functions that run in the compiler. What can its constants do?

## Hint

How many bits does `1 << 64` need?

## Explanation

A constant in Go has no type and no size until it is used. `1 << 64` does not
fit into any integer, but the share of it does. `0.1 + 0.2` is exactly `0.3`,
which is not true for two variables. Only the final result has to fit.

A loop is not a constant. `yearDays` is computed by `main.init` when the program
starts.

## Answer

Exact arithmetic with numbers of any size, but no loops and no functions.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp1UsFupDAM%2FRU3J0ZFEIZ2NIvKrR%2Bw91JVaSZAVLBRCO1WdP59HRim0larCBLbz8%2FPiWcxmnG0hKMonmZhT6LIYtEpbCbVGFGIhkQsRpqcDtag9Bv7oVcWK162H8h5qETd%2B0oEj2YqDxEffeMYNUIJGTw8wOEO0hQIDSx%2BoBo%2BWqM89OQM%2BFYhKNAtq3kl5U7QUncaA83YKgYwzYUvheOLlHL7AsSTV12AyCSDW%2F7vK9wFNWnaUIFksbNoKqwn1GCUbqMdWPQwgzN%2BcghrjfN%2FU%2F4o7Tnnlaj7TlqrlqFqvua%2BK8ftoG9D109JkjxzlTnPYtgfYwh7Lv%2FZf%2FjOK82nUe5RfQaiceqjpZtFy2JBdAoxZt%2FBHG6gJgcvMfRQlOD49cymY4lWfoHfltAHM2j1lyZCoMLzlT68bHQhtfV2WTcl7HN5f7zLpfwFX19ws10Jn69SGZUf7reSg0Kro0p8OMIGlrlQyFOyu0rgoUl%2BO26iQ8bR2xLjCE%2Bcpn6wnXHfYymaLtsfJMdo8OvACnF%2B5vUXWB7m8w%3D%3D)
