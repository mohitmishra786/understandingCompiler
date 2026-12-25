// The loop on one core of the processor, and the kernel on the card.
#include "saxpy.cu"
#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

extern "C" void scale_and_add_c(float *y, const float *x, float a, int n);

static void need(cudaError_t e)
{
    if (e != cudaSuccess) {
        printf("%s\n", cudaGetErrorString(e));
        exit(1);
    }
}

// The median time of 21 runs in microseconds, after 5 runs to warm up.
template <class F> double median(F run)
{
    std::vector<double> t;
    for (int i = 0; i < 26; i++) {
        auto start = std::chrono::steady_clock::now();
        run();
        std::chrono::duration<double, std::micro> d =
            std::chrono::steady_clock::now() - start;
        if (i >= 5)
            t.push_back(d.count());
    }
    std::sort(t.begin(), t.end());
    return t[t.size() / 2];
}

static void measure(int n)
{
    size_t size = n * sizeof(float);
    std::vector<float> x(n), y(n, 1.0f), back(n);
    for (int i = 0; i < n; i++)
        x[i] = (float)(i % 100);
    float *dx, *dy;
    need(cudaMalloc(&dx, size));
    need(cudaMalloc(&dy, size));

    // Both start from the same numbers and make one step: the same result?
    need(cudaMemcpy(dx, x.data(), size, cudaMemcpyHostToDevice));
    need(cudaMemcpy(dy, y.data(), size, cudaMemcpyHostToDevice));
    int blocks = (n + 255) / 256;
    scale_and_add<<<blocks, 256>>>(dy, dx, 3.0f, n);
    need(cudaDeviceSynchronize());
    need(cudaMemcpy(back.data(), dy, size, cudaMemcpyDeviceToHost));
    scale_and_add_c(y.data(), x.data(), 3.0f, n);
    if (memcmp(back.data(), y.data(), size) != 0) {
        printf("different results for n = %d\n", n);
        exit(1);
    }

    double loop = median([&] { scale_and_add_c(y.data(), x.data(), 3.0f, n); });
    double card = median([&] {
        scale_and_add<<<blocks, 256>>>(dy, dx, 3.0f, n);
        need(cudaDeviceSynchronize());
    });
    double copies = median([&] {
        need(cudaMemcpy(dx, x.data(), size, cudaMemcpyHostToDevice));
        need(cudaMemcpy(dy, y.data(), size, cudaMemcpyHostToDevice));
        need(cudaMemcpy(back.data(), dy, size, cudaMemcpyDeviceToHost));
    });
    printf("%11d %12.1f %12.1f %12.1f\n", n, loop, card, copies);
    need(cudaFree(dx));
    need(cudaFree(dy));
}

int main()
{
    printf("%11s %12s %12s %12s\n", "elements", "loop, us", "kernel, us",
           "copies, us");
    for (int n : {1000, 10000, 100000, 1000000, 10000000, 100000000})
        measure(n);
}
