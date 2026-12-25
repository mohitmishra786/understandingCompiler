# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/room.cc
enter_cpp:
    mov     DWORD PTR [rdi], 1
    lock    or QWORD PTR [rsp], 0
    mov     eax, DWORD PTR [rsi]
    test    eax, eax
    sete    al
    ret
