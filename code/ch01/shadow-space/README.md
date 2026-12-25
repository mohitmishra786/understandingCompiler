# The same call on Linux and on Windows

## Question

`five(x, 2, 3, 4, 5)`: where does the caller put the five numbers on Linux,
and where on Windows?

## Hint

Windows passes four arguments in registers. The caller also has to reserve
memory for them.

## Explanation

Linux uses `edi`, `esi`, `edx`, `ecx` and `r8d`. All five fit.

Windows uses `ecx`, `edx`, `r8d` and `r9d`, and the fifth argument goes on the
stack. In front of it lie 32 bytes that belong to the called function, the
shadow space. It can store the four register arguments there. So the fifth
argument is at `[rsp+32]` when the call happens.

The frame has to be a multiple of 16 together with the return address: 32
bytes of shadow space, 8 for the fifth argument and 8 for the return address
are 48. So `sub rsp, 40` is enough, and Clang writes that. MSVC takes 16 bytes
more, which it does not use.

MSVC and Clang for Windows follow the same rules, so code from both can be
linked together. The rules belong to the system and not to the compiler.

## Answer

In five registers on Linux. In four registers and one place on the stack on
Windows, behind 32 reserved bytes.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNplT9tqwzAM%2FRWhp4XZD067rKT0G%2FoB9Sie4gVDKgfbaQOh%2Fz5nZmth0sOROOfosmC0MTrPEdvTgq7DVgkcDPeT6S22SCgw%2BinQ2jhO8OWu9mUtjIAVPgtQga6ArfaaNf8QZhjOf6a50rxohhzBpilwmTcLqAVsBGwFvFXwCir775rzcvKX0Q02PA5E6lVTZ8qPqVyO8liDjKk7kHrHu%2FjV0fpIvVG7%2F2KZTOhtOsy75txs5Ujy5rjztygv8UpPwz5yfgNh1lwj)
