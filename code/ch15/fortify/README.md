# A name that is too long

## Question

`strcpy` copies a name into 16 bytes. What happens with a longer name, and which flags
notice it?

## Hint

The compiler knows the size of the array. `strcpy` does not.

## Explanation

`-D_FORTIFY_SOURCE=3` replaces `strcpy` by a function that also receives the size of the
destination. It stops before the first byte is written outside.

`-fstack-protector-strong` puts a random number between the array and the return address. The
function compares it before it returns. This notices the damage afterwards, but it needs no
known size.

## Answer

Without flags the return address is overwritten. With one of them the program stops.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkFFPwjAQx7%2FKpSYMyAYOEkwmwweVxCcM4oNhhNSuG43jurQdiRK%2Bu7eByJOxfbn79f531%2F%2BeWWmt0mhZtNwzlbIo9FnBMa94LlnEBPOZ1ZURdXKlUBRVKmFsXap0bzNJ8JIZhXkDE%2Bx34ZlSBxzeeZpLyLSheKesctr0YLGRgHwrQeittJAZvQVdOatS2YNuP8GdVulR2ha0ngOx4Qa6taaT4D5BoNOwQqFchqPV7ZHRGqL8bNfUb0Z0Tg9N3fUK4nM0icHjHrRaZzIm8uXB3RkEMBxA9JOeOpW0aDOgbn1IkDyib5SqkObXRybycDSgJ126o8EsmA0gIOtiEd6wg%2F933cN6OpsvnqZv65fZ6%2Fz%2BMR7%2BX5tZx8VHUBrtpCC%2FSWg05hcNVnS%2FAZWMoNY%3D)
