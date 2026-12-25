# A profile in Go

## Question

Go expands functions up to a cost of 80. `price` has a cost above that, and it is called
through an interface. What does a profile change?

## Hint

`go build -pgo=cpu.pprof -gcflags=-m`

## Explanation

The profile comes from the normal profiler of Go, which looks a hundred times each
second where the program is. For the functions that it finds most often the limit is
2,000 and not 80. And if a call through an interface nearly always goes to the same
type, the compiler asks for this type first and expands its function.

## Answer

The call is replaced by a question and the body of the function.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFVW1r2zAQ%2FiuHIWAnnt%2BadCRbB6P7XArd2IckFNWRHVFbMpK8rgv57zu9uE62riMQn0%2FP3T33Jh8CRZVigqtgtT4EbBes8jhoCK97UtNgFdQiiAMlelmatzSFr3sKnWQlBVEBgR15NkJHENCoBL4zvQfCgci6bynXMTxJpikiOykq1lDQeyppsuEdKR8xBrSE8Q3%2BWNsJqSFEWW%2BCqsU%2FJwo1SLLnmrU07YyvQWk0Ro6ME%2F3cYQQiWVUB45rKipT04AiHtSStMuqLInIPOL4YNVQjHJSWfakP8EAUjeGX4HREWpzL9Ax36qvqeQlh491F%2F458MOwbVu81rK6gZdyB0iKLoYim8wxmJ9oFaufR9CIzVntKfjxbK%2FLTnb8rDCCL0mIxLazly0meZe4ot7YVkcaySUxqU%2F9YoIUXx5C5scszU1at%2BtZZ2XQRbHnPwDGZAXo1MEl1LzkYtKOA0mSBXqJpseEn9el8Gd%2BqD3hv3RB0oOUKnaa1WHHBeMM49X610KQJtR8AHD1qea63f1feZ2Q1oUuyEhLu0cjoJW4AHeytgTOZXYFOHOcna3Q8z%2Fs0S1yN8JHxHcZ%2FnVAMUvR8ZxOPIPQ6M8%2FJl14SjWsZebbowM6JPbwRT2H0RhLMKLMP%2BPzoI6A8m%2F2Zhy2WIbhmk4ZyK0bbgeRr2Xlyd4xj%2FpZTdJqw2eTQM2YVGJ9CJZ9lrSL4BPkQH%2Btwbxji2bWkRNMBtc63kYPYBU%2FuTITr22%2B37uYIK3%2B6oxVu6oAR3QlkZG0rb3fkkYZjB3Cqz%2BvkOm3Rnp8ryRau%2FBIf8tzs5PHM9Xq5NAg3xod5ltkT398xrO%2FpPFtevhb2fMDcmwvtespgCu%2BX%2BRImkBee%2BdF3PoYHqmysYdCG1tksxzSlHweJ44BOUBhnAef9fy422sZxd5QR0WQkgvd0ciuRbRVugsnOk5okRQVcgQlvrlC7MRvEB7Gbo6oRRF%2FOrb%2FkhnChaClwUMPIXFRZlvqKYQz8%2FpSi7bC7cvxIBXWTF5cZnolOu89XEBy3%2BPsNQc1HrA%3D%3D)
