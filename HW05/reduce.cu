// reduce.cu
#include "reduce.cuh"
#include <cuda_runtime.h>
#include <stdio.h>

//#define THREADS_PER_BLOCK 256
#define THREADS_PER_BLOCK 2048

// Define a macro for checking CUDA errors
#define CUDA_CHECK_ERROR(err)                                    \
    do {                                                          \
        if (err != cudaSuccess) {                                 \
            fprintf(stderr, "CUDA error in %s at line %d: %s\n",   \
                __FILE__, __LINE__, cudaGetErrorString(err));     \
            exit(err);                                            \
        }                                                         \
    } while (0)

// Reduction kernel using "First Add During Load" (Reduction #4)
__global__ void reduce_kernel(float* g_idata, float* g_odata, unsigned int n) {
    extern __shared__ float sdata[];
    unsigned int tid = threadIdx.x;
    unsigned int i = blockIdx.x * blockDim.x + threadIdx.x;

    sdata[tid] = (i < n) ? g_idata[i] : 0;
    __syncthreads();

    for (unsigned int s = 1; s < blockDim.x; s *= 2) {
        if (tid % (2 * s) == 0) {
            sdata[tid] += sdata[tid + s];
        }
        __syncthreads();
    }

    if (tid == 0) {
        g_odata[blockIdx.x] = sdata[0];
    }
}

// Perform reduction on the input array
__host__ void reduce(float** input, float** output, unsigned int N, unsigned int threads_per_block) {
    unsigned int num_blocks = (N + threads_per_block - 1) / threads_per_block;
    float* d_input = *input;
    float* d_output = *output;

    while (num_blocks > 1) {
        dim3 grid(num_blocks, 1, 1);
        dim3 block(threads_per_block, 1, 1);

        // Allocate shared memory for the kernel
        size_t shared_mem_size = threads_per_block * sizeof(float);

        // Launch the reduction kernel
        reduce_kernel<<<grid, block, shared_mem_size>>>(d_input, d_output, N);

        // Update input and output pointers for the next iteration
        d_input = d_output;
        num_blocks = (num_blocks + threads_per_block - 1) / threads_per_block;
    }

    // Copy the final result back to the host
    CUDA_CHECK_ERROR(cudaMemcpy(*output, d_output, sizeof(float), cudaMemcpyDeviceToDevice));
    
    // Ensure all GPU work is completed before returning
    cudaDeviceSynchronize();
}
