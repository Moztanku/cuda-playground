#include "hello_cuda.cuh"

#include <print>
#include <random>

auto main() -> int {
    const int seed = std::random_device{}();

    cudaError_t err = run_hello_kernel(8, 2, seed);

    if (err != cudaSuccess) {
        std::println(stderr, "CUDA runtime error: {}", cudaGetErrorString(err));
        return 1;
    }

    return 0;
}
