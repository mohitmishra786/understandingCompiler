# A counter that nobody reads

## Question

Is a value needed if somebody uses it?

## Hint

The user may be the value itself, one round later.

## Explanation

`steps` is used by the addition, and the addition by `steps`. A pass that deletes values without
users finds nothing here. A pass that begins at the result and marks what it needs never comes
to `steps`, and so it goes.

## Answer

Only if a result needs it, over any number of steps.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNpNUMFOwzAM%2FRXLp220lI4DU6fyCxw4UsSq1OsipU4VJ0Oo2r%2BTNlTDOTznPb%2BnxBMKiWjLgtXHhLrDqszQtNyHtiesUGGGYoNT86XYwUk8jXICLaBsYE8dtNwB05UcBKHuEXZFw5o9XFpz%2FjL6TJvAonueR70dZNvw1DDEmqeWPKjhKYMfat3SHpP8fdGGYLOY4BXKLfz55kpsUcP%2BeCfXsIQPUP7T1vSEUVuNtwSOfHCc5KhENn5d2WGMj3D39aBS83r2z%2BUh6nb0aXmYv5WQv0NOg%2Fa5MdcBcvFdrcoXvH3G8wvRGG%2F0)
