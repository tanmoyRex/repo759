#include "stencil.cuh"
#include <cuda_runtime.h>

__global__ void stencil_kernel(const float* image, const float* mask, float* output, unsigned int n, unsigned int R) {
    extern __shared__ float shared_data[]; // Dynamically allocated shared memory for mask and image slices
    
    int tid = threadIdx.x;
    int i = blockIdx.x * blockDim.x + tid;
    
    // Load mask into shared memory
    if (tid <= 2 * R) {
        shared_data[tid] = mask[tid];
    }
    
    __syncthreads();
    
    float result = 0.0f;
    
    if (i < n) {
        for (int j = -R; j <= R; j++) {
            // Ensure valid image indices
            int index = i + j;
            if (index < 0) {
                index = 0;
            } else if (index >= n) {
                index = n - 1;
            }
            
            // Convolution computation
            result += image[index] * shared_data[j + R];
        }
        output[i] = result;
    }
}

__host__ void stencil(const float* image, const float* mask, float* output, unsigned int n, unsigned int R, unsigned int threads_per_block) {
    int num_blocks = (n + threads_per_block - 1) / threads_per_block;
    stencil_kernel<<<num_blocks, threads_per_block, (2 * R + 1) * sizeof(float)>>>(image, mask, output, n, R);
    cudaDeviceSynchronize(); // Wait for the GPU to finish
}
