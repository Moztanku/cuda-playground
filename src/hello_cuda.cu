#include "hello_cuda.cuh"

#include <cstdint>
#include <cstdio>

__device__ uint32_t get_thread_id();
__device__ uint32_t get_random_number(uint32_t min, uint32_t max, uint32_t seed);

__global__ void hello_kernel(int clockRateKHz, int seed) {
    const long long start = clock64();
    const long long ms = get_random_number(100, 4000, get_thread_id() * seed);

    while(clock64() - start < ms * (long long)clockRateKHz);

    std::printf("Hello from GPU block %d thread %d, delay: %llu\n", blockIdx.x, threadIdx.x, ms);
}

cudaError_t run_hello_kernel(int blocks, int threads, int seed) {
    int clockRateKHz;
    cudaDeviceGetAttribute(&clockRateKHz, cudaDevAttrClockRate, 0);

    cudaStream_t stream;
    cudaStreamCreate(&stream);

    hello_kernel<<<blocks, threads, 0, stream>>>(clockRateKHz, seed);

    cudaError_t err = cudaGetLastError();

    if (err != cudaSuccess) {
        return err;
    }

    std::printf("Hello from CPU, launched kernel with %d blocks and %d threads per block\n", blocks, threads);

    cudaStreamSynchronize(stream);
    cudaStreamDestroy(stream);

    return cudaSuccess;
}

__device__ uint32_t get_thread_id() {
    return blockIdx.x * blockDim.x + threadIdx.x;
}

__device__ uint32_t get_random_number(uint32_t min, uint32_t max, uint32_t seed) {
    const uint32_t random = seed * 1103515245 + 12345;

    return min + (random % (max - min + 1));
}
