# Count the commas

## Question

A comparison gives 16 answers of 8 bits. The counter has 64 bits. How do they come
together?

## Hint

What must happen to a byte before it can be added to a number of 64 bits?

## Explanation

`pcmpeqb` compares 16 letters with 16 commas. GCC then widens the answers in three
steps, to 16, 32 and 64 bits, and adds eight pairs. That takes far more
instructions than the comparison.

Clang handles fewer letters in a round and widens less. The Go compiler 1.26.12
does not vectorize loops at all.

Exercise 3 of this chapter keeps the counters small and widens rarely.

## Answer

By widening, and that is most of the work.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVVGtv0zAU%2FSsXI23JmnRNh7YpowiBxFcQX%2Buocj0nWHOuI8eBscd%2F5zoPlm5oEvmQ1Pd5zvFR71mr2lZbbFm%2BvWf6muVZwozAqhOVYjmTLGGt7ZwMB2OxAmnrWrSRpB4P8odwcOLVrU%2Bgz2LM8Z4j0NOfS9vhNWxgdTUES%2Bsg6jO6j9LnPSB9Fot4qBiqQtdiA2HyVhew2cBxcjzOcMp3DociCj1yJJAEq9FGuSciTFbZ%2BZpStvEDQ5Z%2BXUPa%2BuuNzC7YYzLVyUB4fZZdviwu0aYdOmtMaqxt2ll7MQ1YHyjmutbPRWu6PZQ4yRYI5XC07S6LGNIP0LX6TsGoWEgutVcuipelNuHHw9GRfAAZBNiTAvFSEmsfxT1tjm%2B3aHc1LTeq4BhWddiKUgFNUqQRZ585e1q%2FcxOCk%2BH%2BussEMB9QvMQzYibGed4aLVWel87WOyd%2B7Rrh%2FDCMJsTxK9fgsmy1Wj2Tdibf2YF8d7qaq6duG%2Bv8jAHlRwrbk%2BJfJA4Y%2FCR79j4Z08%2Bd2PtrtVwi3cYDCf3XeB81%2Bi%2FE9ZO1JpKj%2F%2BL%2FNODdKrvInhGH78oo0aovgpCnpa21T0snapU2lnYqN1Pm3YEylT2wlZA3FIdaaAxO0HUvFGdl7TkLkdPTyuZIQ41GxbHsUM5dCNti%2F9uTYNFAmpbHQTbugzK7hEyXb8DRftUbc8hxr0uY9JhCoYVGLBbDMThzeM2FGh3bwwigo3EbzcOwaYQ2oIo4E8k%2BSSRncXxFBW82cDatawRqGYV%2FmnENUV5%2Bc0TAIDXaG2p65VYqk63PD%2F0YNC8e%2FwCbXact)
