// Problem 1

// matmul.cu

#include "matmul.cuh"

// Helper function to get the 1D global thread ID
__device__ int get_global_thread_id() {
    return blockIdx.x * blockDim.x + threadIdx.x;
}

__global__ void matmul_kernel(const float* A, const float* B, float* C, size_t n) {
    int tid = get_global_thread_id();
    if (tid < n * n) {
        int row = tid / n;
        int col = tid % n;
        float sum = 0.0f;
        for (int i = 0; i < n; ++i) {
            sum += A[row * n + i] * B[i * n + col];
        }
        C[tid] = sum;
    }
}

void matmul(const float* A, const float* B, float* C, size_t n, unsigned int threads_per_block) {
    // Calculate the number of blocks needed
    size_t num_blocks = (n * n + threads_per_block - 1) / threads_per_block;
    
    // Launch the kernel with the specified number of threads per block
    matmul_kernel<<<num_blocks, threads_per_block>>>(A, B, C, n);
    
    // Wait for the kernel to finish
    cudaDeviceSynchronize();
}
