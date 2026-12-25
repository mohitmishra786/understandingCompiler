# Every order of the blocks

## Question

A function has eight blocks, and we know how often the program goes from one to another.
In which order should they stand in memory?

## Hint

Going to the next block is free. Every other step is a jump.

## Explanation

`best_order` tries all 5,040 orders with the entry in front and counts the jumps. This is
only possible for small functions. Exercise 5 shows how compilers do it.

## Answer

The frequent way without a jump, and the rare blocks behind it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtVU2P2jAQ%2FSvTHFYQwmeldgVLq95666U3QIsJhnWb2JHtLEXZ%2FPfO2AlJlnb7oTUIYvvNeOa9mbgIDDdGKGmC%2BaoIxD6YT6MgYfKYsyMP5kEcRIFRuY5pMg7h6wOHTKujZimcuLSwjVUu7RasSLmBg1Yp7BIVf4ctPeO6qudWbUcQjtfSWJ3HFozlGRQg0AlBI4QuIFHyCM7lAsrFBZuws8pthVZ6z%2FXqdlOhv%2BVpZjy6mfdizMk6eOjwkXt2oZgI%2FG47kNB4BE1M%2F%2BrkHTf23jnq%2FaOftUTaPqsTqIPlEvYKabItFincj%2FDJWyNbtCf5j%2BoMEEQq5565V8tvLYu1BBzOo8lTWMJk4ZcOSoNLUrhF%2FLvzVvg4GPShsqRBKGZbtjRODyLh0PMqMbuBN0swK7EZkcr9BkeD2cGgZSoO0EN%2FA5jCclklA09PUPuincafVc%2B8UR6DatPXkN8v%2FZ%2FmNteSULhekjLGMitieFRiD%2BbEMpd2yDxT4a6hyZVdssdMQ1Y5DRnNdvVshzNE1J6pVfQZ%2BCPHXxc%2B6u%2B0rbJynZIpIyx2H2wZtpCSdX80UVl9vmdJ0utWo1SnqCK%2Fo3uXjnr8oRh%2BY9U9MaQGaPHhhbqI1KkKjG7kihQp8cVKK1WV1hVK37pF2vI3xneu6YYf3OyZ0i4cdI%2Forsad4mXWV68%2F87p8neQ3l%2BCoWCNozcWmHV0thSPf1%2BJ1OpELum3294eUl6p8hTfPRaqrykFiimJSRjApX%2Bj4NmddaeuwESsqB%2F%2Bl%2BHWaHUE7dP%2BS6RtPNWCvUWPhbYS9hs1zNsgDNRg18bjT%2B2ThWxTvtVilGb6qdHP3BfFx%2Bm6GWyqz%2FlIMhl9mMDR2v4yn74MyqnEx3ZGzt9PbF8Ab%2FPwEfV9aug%3D%3D)
