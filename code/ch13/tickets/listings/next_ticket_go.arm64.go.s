// Go 1.26.12, arm64
// go build go/ticket.go
nextTicket:
    nop
    adrp    x27, runtime.mheap_
    ldrb    w1, [x27, #1485]
    tbz     w1, #0, .L1
    orr     x1, xzr, #1
    adrp    x2, runtime.mheap_
    add     x2, x2, #1512
    ldaddal w1, w3, [x2]
    add     x3, x3, x1
    b       .L3
.L1:
    orr     x1, xzr, #1
    adrp    x2, runtime.mheap_
    add     x2, x2, #1512
.L2:
    ldaxr   w3, [x2]
    add     x3, x3, x1
    stlxr   w27, w3, [x2]
    cbnz    x27, .L2
.L3:
    mov     x0, x3
    ret
