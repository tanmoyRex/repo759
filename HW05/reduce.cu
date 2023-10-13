// reduce.cu
#include "reduce.cuh"

// Reduction kernel with the "First Add During Load" approach
__global__ void reduce_kernel(float *g_idata, float *g_odata, unsigned int n) {
    // Load data into shared memory
    extern __shared__ float sdata[];
    unsigned int tid = threadIdx.x;
    unsigned int i = blockIdx.x * blockDim.x + threadIdx.x;

    if (i < n) {
        sdata[tid] = g_idata[i];
    } else {
        sdata[tid] = 0.0f;
    }

    __syncthreads();

    // Reduce within the block
    for (unsigned int s = 1; s < blockDim.x; s *= 2) {
        if (tid % (2 * s) == 0) {
            sdata[tid] += sdata[tid + s];
        }
        __syncthreads();
    }

    // Write the block's sum to global memory
    if (tid == 0) {
        g_odata[blockIdx.x] = sdata[0];
    }
}

// Host function to perform the reduction
__host__ void reduce(float **input, float **output, unsigned int N, unsigned int threads_per_block) {
    // Determine the number of blocks and threads per block
    unsigned int num_blocks = (N + threads_per_block - 1) / threads_per_block;
    unsigned int num_blocks_orig = num_blocks;

    while (num_blocks > 1) {
        // Allocate device memory for input and output
        float *d_input, *d_output;
        cudaMalloc((void**)&d_input, num_blocks * sizeof(float));
        cudaMalloc((void**)&d_output, num_blocks * sizeof(float));

        // Copy the input data to the device
        cudaMemcpy(d_input, *input, num_blocks_orig * sizeof(float), cudaMemcpyDeviceToDevice);

        // Launch the reduction kernel
        reduce_kernel<<<num_blocks, threads_per_block, threads_per_block * sizeof(float)>>>(
            d_input, d_output, num_blocks_orig);

        // Update input and output pointers
        *input = d_output;
        *output = d_input;

        // Update the number of blocks for the next iteration
        num_blocks = (num_blocks + threads_per_block - 1) / threads_per_block;
    }

    // Synchronize for timing purposes
    cudaDeviceSynchronize();
}
