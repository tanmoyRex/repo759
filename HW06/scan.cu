// scan.cu
#include "scan.cuh"
#include <cuda_runtime.h>
#include <device_launch_parameters.h>

// Hillis-Steele scan kernel
__global__ void hillis_steele(float* data, int n, int offset) {
    int idx = threadIdx.x + blockIdx.x * blockDim.x;
    
    if (idx >= offset && idx < n) {
        data[idx] += data[idx - offset];
    }
}

void scan(const float* input, float* output, unsigned int n, unsigned int threads_per_block) {
    float *d_data;
    cudaMalloc(&d_data, n * sizeof(float));
    cudaMemcpy(d_data, input, n * sizeof(float), cudaMemcpyHostToDevice);

    for (int offset = 1; offset < n; offset <<= 1) {
        int num_blocks = (n + threads_per_block - 1) / threads_per_block;
        hillis_steele<<<num_blocks, threads_per_block>>>(d_data, n, offset);
        cudaDeviceSynchronize();
    }

    cudaMemcpy(output, d_data, n * sizeof(float), cudaMemcpyDeviceToHost);
    cudaFree(d_data);
}
