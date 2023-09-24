// vscale.cu
#include "vscale.cuh"

__global__ void vscale(const float *a, float *b, unsigned int n) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;

    // Ensure the thread is within the valid range of array elements
    if (tid < n) {
        // Perform element-wise multiplication
        b[tid] = a[tid] * b[tid];
    }
}
