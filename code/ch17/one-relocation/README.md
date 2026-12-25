# One gap, filled by hand

## Question

The compiler writes `e8 00 00 00 00` for a call. Which four bytes belong there?

## Hint

The processor adds the four bytes to the address of the *next* instruction.

## Explanation

The gap begins one byte after `e8`, and the next instruction begins four bytes after the gap.
So the number is `target - (place + 4)`. The relocation in the object file says the same:
`tax - 4`, relative to the place. On Arm64 the whole call is one word, and the distance is
counted in words and lies in its last 26 bits.

The test acts as the processor: it takes the finished bytes, computes where they lead, and
compares this with the target.

## Answer

`target - 4 - place`, as a little-endian number.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVkl1LwzAYhf%2FKIYJ0Y98rVeYHeCN45Y13VraYxDbQJiUfOpn776bJNndrSiHvOcnJ%2B8C7I1ZYK7WyZPW6I5KT1XxEGqoqTytBVoSREbHaG9YXF1KxxnOBW%2Bu4VG5S35fqXDRSVVEs1XSIR9k0cLVARTtQB8q5Ca9h0zWUic0EL8FjNByytfYNR6XhNDaOmkq44A%2BnpfrUkqOjjtXr7XWReWVlpQQHq6nBMCSP4EMrRb52iLlndQoalGpXKoQV9OUi6FxaRxUTuEN20AZZOowx8vDHpMFNutaKlnXfWXzr8nh3hLz39wfWhwSiFR5MW%2BSQNuwFvrThEzw5i4Zah0WBdxkKpr1y0bSJ0h9bS6TUtNlJ6oP%2FAXkyYnyPeCJLVJgiP5AZ4bxRyGLvl5htP9gsrgF%2BkKWAXp4tP%2BI6EIeZYLrtZCPM39wQVs2LRbB059JAkfHzAuMwKndsfkX2b%2BH7BcP8y%2BY%3D)
