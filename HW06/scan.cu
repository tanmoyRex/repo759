// Author: Nic Olsen

#include "scan.cuh"
#include <cuda_runtime.h>

// Kernel for the Hillis-Steele scan
__global__ void hillis_steele(float* input, float* output, unsigned int n) {
    extern __shared__ float temp[];
    int tid = threadIdx.x;
    int pout = 0, pin = 1;

    // Load input into shared memory
    temp[pout * n + tid] = (tid > 0) ? input[tid - 1] : 0;
    __syncthreads();

    for (int offset = 1; offset < n; offset *= 2) {
        pout = 1 - pout;
        pin = 1 - pout;
        if (tid >= offset) {
            temp[pout * n + tid] = temp[pin * n + tid] + temp[pin * n + tid - offset];
        } else {
            temp[pout * n + tid] = temp[pin * n + tid];
        }
        __syncthreads();
    }

    output[tid] = temp[pout * n + tid];
}

// Wrapper function to call the Hillis-Steele scan kernel
__host__ void scan(const float* input, float* output, unsigned int n, unsigned int threads_per_block) {
    float* d_input;
    float* d_output;
    int num_blocks = (n + threads_per_block - 1) / threads_per_block;

    // Allocate device memory
    cudaMalloc((void**)&d_input, n * sizeof(float));
    cudaMalloc((void**)&d_output, n * sizeof(float));

    // Copy input data to device
    cudaMemcpy(d_input, input, n * sizeof(float), cudaMemcpyHostToDevice);

    // Launch the Hillis-Steele scan kernel
    hillis_steele<<<num_blocks, threads_per_block, threads_per_block * sizeof(float)>>>(d_input, d_output, n);
    cudaDeviceSynchronize();

    // Copy the result back to the host
    cudaMemcpy(output, d_output, n * sizeof(float), cudaMemcpyDeviceToHost);

    // Free device memory
    cudaFree(d_input);
    cudaFree(d_output);
}
