
**Which optimizations**

| Flag | What it does | GCC, Clang | MSVC |
|---|---|---|---|
| `-O0` | none, for the debugger | both | `/Od` |
| `-Og` | only what leaves the debugger useful | both |  |
| `-O1` | the ones that cost little time | both |  |
| `-O2` | the usual choice for a release | both | `/O2` |
| `-O3` | larger code where it may be faster | both |  |
| `-Os` | like `-O2`, but smaller | both | `/O1` |
| `-Oz` | as small as possible | both |  |
| `-flto` | keep the program open until it is linked | both | `/GL` |
| `-flto=thin` | the same with summaries, in parallel | Clang |  |
| `-fprofile-generate` | count while the program runs | both | `/GENPROFILE` |

**Which processor**

| Flag | What it does | GCC, Clang | MSVC |
|---|---|---|---|
| `-march=x86-64-v3` | may use AVX2, BMI and FMA | both | `/arch:AVX2` |
| `-march=native` | may use all that this machine has | both |  |
| `-mtune=znver5` | order the instructions for one processor | both | `/favor:AMD64` |
| `-mprefer-vector-width=512` | choose the width of vectors | both | `/vlen=512` |

**What may be assumed**

| Flag | What it does | GCC, Clang | MSVC |
|---|---|---|---|
| `-fwrapv` | signed numbers wrap around | both |  |
| `-fno-strict-aliasing` | types may share a place | both |  |
| `-fno-delete-null-pointer-checks` | address 0 may be used | both |  |
| `-ffp-contract=off` | never join a product and a sum | both | `/fp:precise` |
| `-frounding-math` | the direction of rounding may change | both | `/fp:strict` |
| `-ffast-math` | all of the freedoms for floats | both | `/fp:fast` |
| `-fassociative-math` | floats may be added in any order | both |  |
| `-ffinite-math-only` | no infinity and no NaN | both |  |
| `-fno-math-errno` | functions need not set `errno` | both |  |
| `-fno-builtin` | `memcpy` and others are plain functions | both | `/Oi-` |

**One optimization**

| Flag | What it does | GCC, Clang | MSVC |
|---|---|---|---|
| `-fno-inline` | expand no call | both | `/Ob0` |
| `-foptimize-sibling-calls` | turn calls at the end into jumps | both |  |
| `-funroll-loops` | copy the body of more loops | both |  |
| `-fno-tree-vectorize` | no vectors, name of GCC | both |  |
| `-fno-vectorize` | no vectors in loops, name of Clang | Clang |  |
| `-fno-slp-vectorize` | no vectors outside of loops, name of Clang | Clang |  |
| `-floop-interchange` | exchange two loops | both |  |
| `-fmodulo-sched` | let the rounds of a loop overlap | GCC |  |
| `-fipa-cp-clone` | copy a function for one argument | GCC |  |
| `-ffunction-sections` | let the linker drop single functions | both | `/Gy` |

**Reports and listings**

| Flag | What it does | GCC, Clang | MSVC |
|---|---|---|---|
| `-S` | write assembly | both | `/FA` |
| `-masm=intel` | the notation of this book | both |  |
| `-g` | store lines and variables | both | `/Z7` |
| `-fno-omit-frame-pointer` | keep the chain of frames for `perf` | both |  |
| `-fopt-info` | what was optimized, GCC | GCC |  |
| `-fopt-info-vec-missed` | which loops stayed as they were, GCC | GCC | `/Qvec-report:2` |
| `-Rpass=inline` | what was expanded, Clang | Clang |  |
| `-Rpass-missed=loop-vectorize` | which loops stayed as they were, Clang | Clang | `/Qvec-report:2` |
| `-fsave-optimization-record` | all remarks in a file | both |  |
| `-fdump-tree-optimized` | the last GIMPLE | GCC |  |
| `-emit-llvm` | LLVM IR in place of machine code | Clang |  |

**Safety**

| Flag | What it does | GCC, Clang | MSVC |
|---|---|---|---|
| `-Wall` | the common warnings | both | `/W4` |
| `-fsanitize=address` | look for wrong addresses at run time | both | `/fsanitize=address` |
| `-fsanitize=undefined` | look for undefined behavior | both |  |
| `-fsanitize=thread` | look for data races | both |  |
| `-fsanitize=memory` | look for unset memory | Clang |  |
| `-fsanitize=type` | look for types that share a place | Clang |  |
| `-fstack-protector-strong` | check the frame before the return | both | `/GS` |
| `-fhardened` | several of these protections together | GCC |  |
| `-ftrivial-auto-var-init=zero` | clear local variables | both |  |
| `-D_FORTIFY_SOURCE=3` | check the sizes of copies | both |  |
