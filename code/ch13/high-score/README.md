# The highest score

## Question

Many threads report scores. How do you keep the highest one without a lock?

## Hint

Only store if the value is still the one that you have compared.

## Explanation

A compare and exchange stores the new value only if the old one is still there. If
another thread was faster, it returns the value of that thread, and the loop decides
again.

Rust has `fetch_max` for it. On x86-64 it is the same loop. On an Arm64 processor
with atomic instructions it is a single one.

## Answer

With a loop around a compare and exchange.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9klFr2zAUhf%2FKnQrBWd01caAMJS2MPe0p0Nc6uKp8G4vZV0aSGxeT%2Fz7JckizsepJ9j33XOk7GphFa5Umy%2FjTwFTJ%2BDJltaB9J%2FbIOJPX1yxlVndGhs8rRbLuSoSNcLpR8iGnnKwTTkl406oE0g4T60rOo2CjyD3A7AWtS8HvwUptcJ7TkBP4Jf1oh31rQHROg8Fa9FjCPYweDTbavBfalGiKqbaOjaMXInlpMP9Wa1Emk2Q%2BaQ6VqhGSUbaJk2E2i7VpfRmbpW5aYbDAXlb%2B7lgcUPwe%2B9LYlp5ONp%2Bf29dwewvPQfUMla5LC65CIDzAm6g7v9OHnI6BEPYODUHOfubszKmQbfsvq69%2Fs4IhUp0K8ecavLFPJpzcX9Kc82P75V3mK7p1MVd242fc%2ByCzBdxsM3ZMJ6EMOWer5fdP1buTPrt4GKaz7uPL6CzGzOw7ydONOB9%2BjJtfqyyFbYhR0Z7zxwjzuA5wrp5IF413rnGXU9u9wAWuV4qwjE0CAA6zD5YjDA5qlXlMMZkx0Fd0svKmfTLF93h%2BGf8FZ5bLxWJxCWMbAOyOfwBehQr4)
