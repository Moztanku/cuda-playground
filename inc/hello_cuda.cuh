#pragma once

#include <cuda_runtime.h>

cudaError_t run_hello_kernel(int blocks, int threads, int seed);
