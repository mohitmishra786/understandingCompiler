# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/room.cc
enter_cpp:
    mov     dword ptr [rdi], 1
    lock    or dword ptr [rsp - 64], 0
    mov     eax, dword ptr [rsi]
    test    eax, eax
    sete    al
    ret
