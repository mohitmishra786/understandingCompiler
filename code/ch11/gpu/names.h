/* NVIDIA's compiler knows these names. Clang alone does not, so here they are. */
#if defined(__clang__) && !defined(__NVCC__)
#define __global__ __attribute__((global))
#define __device__ __attribute__((device))
#include <__clang_cuda_builtin_vars.h>
#endif
