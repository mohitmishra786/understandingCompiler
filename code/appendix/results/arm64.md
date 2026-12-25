
**Moving**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `mov x0, x1` | copy a register | 0, 0.2 |
| `ldr x0, [x1]` | load 8 bytes | 4, 0.33 |
| `str x0, [x1]` | store 8 bytes | 1, 0.5 |
| `ldrb w0, [x1]` | load a byte, zeros above it | 4, 0.33 |
| `ldrsw x0, [x1]` | load 4 bytes with a sign | 4, 0.33 |
| `ldp x0, x1, [x2]` | load two registers | 4, 0.67 |
| `stp x0, x1, [x2]` | store two registers | 1, 0.5 |
| `adrp x0, name` | the page of an address | 1, 0.25 |
| `movk x0, #1, lsl #16` | replace 16 of the bits | 1, 0.25 |

**Arithmetic**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `add x0, x1, x2` | sum (also `sub`) | 1, 0.25 |
| `add x0, x1, x2, lsl #2` | sum with a shifted number | 1, 0.25 |
| `subs x0, x1, x2` | difference, sets the flags | 1, 0.33 |
| `mul x0, x1, x2` | product, lower half | 2, 0.5 |
| `madd x0, x1, x2, x3` | product, then a sum | 2, 1 |
| `msub x0, x1, x2, x3` | a number minus a product | 2, 1 |
| `smull x0, w1, w2` | product with 64 bits | 2, 0.5 |
| `sdiv w0, w1, w2` | quotient, 32 bits (`udiv`: without a sign) | 12, 12 |
| `sdiv x0, x1, x2` | quotient, 64 bits | 20, 20 |

**Bits**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `and x0, x1, x2` | bits set in both (also `orr`, `eor`) | 1, 0.25 |
| `bic x0, x1, x2` | clear the bits that the last one has | 1, 0.25 |
| `lsl x0, x1, #3` | shift left (`lsr`, `asr`: right) | 1, 0.25 |
| `sxtw x0, w1` | make 64 bits from 32 with a sign | 1, 0.25 |
| `rev w0, w1` | reverse the bytes | 1, 0.25 |
| `clz w0, w1` | count the zeros at the top | 1, 0.25 |

**Comparing and choosing**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `cmp x0, x1` | subtract and keep only the flags | 1, 0.33 |
| `cset w0, lt` | a condition as 0 or 1 | 1, 0.25 |
| `csel w0, w1, w2, lt` | one of two registers | 1, 0.25 |
| `cbz x0, next` | jump if zero (`cbnz`: if not) | 1, 0.5 |
| `tbz x0, #3, next` | jump if one bit is zero | 1, 0.5 |
| `b.lt next` | jump if a condition is true | 1, 0.5 |
| `b next` | jump | 1, 0.5 |
| `bl next` | jump and keep the way back in `x30` | 1, 0.5 |
| `ret` | jump back | 1, 0.5 |

**Floating point**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `fmov s0, s1` | copy | 2, 0.5 |
| `fadd s0, s1, s2` | sum (`d` in place of `s`: `double`) | 2, 0.5 |
| `fmul s0, s1, s2` | product | 3, 0.5 |
| `fmadd s0, s1, s2, s3` | product and sum with one rounding | 4, 0.5 |
| `fdiv s0, s1, s2` | quotient | 10, 10 |
| `fcmp s0, s1` | compare | 2, 1 |

**Vectors**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `ldr q0, [x1]` | load 16 bytes | 6, 0.33 |
| `add v0.4s, v1.4s, v2.4s` | four sums of `int` | 2, 0.5 |
| `fadd v0.4s, v1.4s, v2.4s` | four sums of `float` | 2, 0.5 |
| `fmla v0.4s, v1.4s, v2.4s` | four products, added to four sums | 4, 0.5 |
| `addv s0, v1.4s` | the sum of four `int` | 2, 1 |
| `cnt v0.8b, v1.8b` | count the ones of each byte | 2, 0.5 |
| `dup v0.4s, w1` | the same value four times | 3, 3 |

**Several threads**

| Instruction | What it does | Neoverse N2 |
|---|---|---|
| `ldar w0, [x1]` | load, and nothing behind it comes before | 4, 0.33 |
| `stlr w0, [x1]` | store, and nothing before it comes behind | 1, 0.5 |
| `ldxr w0, [x1]` | load and watch the place | 4, 0.33 |
| `stxr w2, w0, [x1]` | store if nobody has written there | 5, 0.67 |
| `dmb ish` | wait until loads and stores are in order | 1, 0.2 |
