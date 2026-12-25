# The same ticket twice

## Question

Two threads draw a million tickets each. Which number has the last ticket?

## Hint

`++` on a number in memory is a load, an addition and a store.

## Explanation

Two threads can load the same number, and then two people have the same ticket.
`wrong/ticket.c` loses tickets in this way.

An atomic addition does the three steps at once. On x86-64 it is one instruction with
`lock`, also with a relaxed order. On Arm64 it is a loop of `ldxr` and `stxr`, or one
instruction on newer processors.

## Answer

Two million, if the addition is atomic.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNlHtr2zAQwL%2BKUGHYJHHjtHvgPli3daNssNEV9kcdjCfLqagtGVlu%2BiDffXeS3cpZ94ghPp90r9%2Bd9EBb3rZCyZYmlw9UFDSJp7TK5arLV5wmlNEpbVWnGX7sCMmqruDksDVFblQtWHR1nMpUuo9MSEOqvDWZEeyamwNcQp3kt4MuuFGiCFP5kEoCP1xVVUGOSO%2Bi5IZdZXlRZPy2qQQTJnjhuZySeOos%2F%2BdX81rpu0zpgutM8yq%2F5UV44Ow1N52WNviExKDcYLaYHVGSZ2DIt3L9%2Fwz%2FGBhiAFCm6kZUXD9Bp2wVv1rAkmqM6wadfV2QGXA%2BYvFrupkO%2Bxg2Z7EXv%2FnL5uWwfTHu5WTyfDddYbaRrcmhDAKuksSpD6FFx35XM9Y0trPQVA4EU%2Fo%2BpWSrzbgpeELXw97yEj2iDICZjfksuKcGPQ%2Fvd3YWxWSymBMg4wHZGwHRXWt8Il3LXRbtnWRD%2FUnycGKFs73FlHzFxIRcJcm5S25z4GH7cvL9Irs4e%2F%2F59CIhj1Yw3I9ykki%2BDuahtdq5lCqrIZ%2BKL1PZdD%2FJCGkpR0R1G4RkdkwEeOyxevHGLM89cn8Bp%2BN4Pp9vTZKHa3%2BE616sfFo3ufYbmtjEjsi8n41GabNdAniAGrwC%2Brl461Cf1%2BtAIOXxeYpOisKeqqhWUhklBfvnSNzP49fxVmFIhect%2FwjOyayEiGZW6rzms0bB%2BHLtVf5yVPlK%2BYU3ObsGPalzIe0NV9taA5BNSssa%2Fpyo2kHCgfLlXVcwqkJ77fQsL2zJ%2FU0TnUmzt8Dl3d2VSiQkWQnJU1l2klmubjsixZ0INTXeUXPLiC%2BIw%2F6Cs7aYOVjZ%2FRi65VySy32YhXjZx36nVDUsr3NhCKYd%2FQDpk1Zdg0ul0sSQBFsO70OyD6%2FJxHlNDRo9hkbFShEMPsTFp%2BAld%2B6jD3DpBuGwgK5F71qAaxxTFJ%2Fc4yNKm%2Fmlj2IZfV%2FnTWB0x0N%2FL%2FisTfQNzq6pZJBScwVnHXpP3JQRsxaMpzT0LVQbnd7C9R572s0g9sLGJW2%2FbCGIyOnGAdW19f7nS6yKF6%2FGZxHncbn5BQL9kfk%3D)
