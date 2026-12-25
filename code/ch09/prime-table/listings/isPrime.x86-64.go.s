# Go 1.26.12, x86-64
# go build go/primes.go
isPrime:
    movzx   ecx, al
    lea     rdx, [rip+main.primes]
    movzx   eax, BYTE PTR [rdx+rcx]
    ret
