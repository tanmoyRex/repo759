#include "matmul.cuh"

// Template function for integer matrices
template <typename T>
__global__ void matmul_kernel(const T *A, const T *B, T *C, unsigned int n) {
    // Calculate the row and column indices
    int row = blockIdx.y * blockDim.y + threadIdx.y;
    int col = blockIdx.x * blockDim.x + threadIdx.x;

    T sum = 0;

    // Shared memory for tiles
    __shared__ T tileA[block_dim][block_dim];
    __shared__ T tileB[block_dim][block_dim];

    for (int k = 0; k < n / block_dim; k++) {
        // Load tiles into shared memory
        tileA[threadIdx.y][threadIdx.x] = A[row * n + k * block_dim + threadIdx.x];
        tileB[threadIdx.y][threadIdx.x] = B[(k * block_dim + threadIdx.y) * n + col];

        // Synchronize to make sure the tiles are loaded
        __syncthreads();

        // Compute the product for the tile
        for (int i = 0; i < block_dim; i++) {
            sum += tileA[threadIdx.y][i] * tileB[i][threadIdx.x];
        }

        // Synchronize to make sure all multiplications are done
        __syncthreads();
    }

    // Store the result in C
    C[row * n + col] = sum;
}

// Template function for matrix multiplication
template <typename T>
__host__ void matmul(const T *A, const T *B, T *C, unsigned int n, unsigned int block_dim) {
    dim3 threads(block_dim, block_dim);
    dim3 blocks(n / block_dim, n / block_dim);
    matmul_kernel<<<blocks, threads>>>(A, B, C, n);
    cudaDeviceSynchronize(); // For timing purposes
}

// Instantiate the functions for different data types
template void matmul(const int *A, const int *B, int *C, unsigned int n, unsigned int block_dim);
template void matmul(const float *A, const float *B, float *C, unsigned int n, unsigned int block_dim);
template void matmul(const double *A, const double *B, double *C, unsigned int n, unsigned int block_dim);
