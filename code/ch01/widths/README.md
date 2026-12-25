# From 32 to 64 bits and back

## Question

A register has 64 bits and an `int` has 32. What must be done to use an `int`
as a `long`, and what to go back?

## Hint

Take the number -1 as 32 ones. Which 64 bits mean -1? And which 64 bits mean
4294967295?

## Explanation

For a signed number the upper half has to be a copy of the sign, the highest
bit. `movsx` and `movsxd` do this. For an unsigned number the upper half has
to be zero. On x86-64 every instruction that writes a 32-bit register clears
the upper half of the 64-bit register, so an ordinary `mov eax, edi` is a
conversion.

Going from 64 bits to 32 throws the upper half away. `mov eax, edi` does that
as well. It is correct for a number and fatal for an address, which loses
its upper half.

A byte is extended by the function that receives it. The calling convention
for x86-64 Linux says nothing about the upper bits of a register that holds a
small argument. GCC extends the value in the called function. Clang relies on
the caller to have done it.

## Answer

A signed value needs a sign extension, an unsigned one needs zeros above it.
Both take one instruction. The way back takes a copy of the lower half.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkU1qwzAQha8yTDc2JGA5JS0u7aYH6AGiYBxFcQTyyOiHuoTcvXYiJ21aggVaSPO%2BJ82bAzrpnDLksFgdUG2xYDPUFdWhqiUWKHCGzgQrhoM2VMPOmqZU5JN%2BQ5dyOnCCflnpgyXoXjgdOXEK5FRNcgtXarxKLrU7%2FGB%2Fos7ScvPlZRIxsa%2FsJPYEXV6bgmnzWe4rvUtO3%2F4rHtpOI9FnI0zTKi3tNT8UNVvmfcm0%2Fhwszj9ymDu%2FfRXsCY%2BzUSeGnPMFe74jXo%2Fy%2FNdYbHD%2B52QeVmTKpq9ruebUhg3Izsv%2BuxzfOcKOLmMrrUu6AtQiT2H%2BBmr5CLHBDio3nGMYEy3HcKNviL7hxjdE3%2F8js4xlWXYTw9D8%2BvgNdbTiAg%3D%3D)
