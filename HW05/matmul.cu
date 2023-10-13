#include <stdio.h>
#include <stdlib.h>

#define TILE_WIDTH 16

__global__ void matmul_kernel(const int *A, const int *B, int *C, int n) {
    __shared__ int As[TILE_WIDTH][TILE_WIDTH];
    __shared__ int Bs[TILE_WIDTH][TILE_WIDTH];

    int bx = blockIdx.x;
    int by = blockIdx.y;
    int tx = threadIdx.x;
    int ty = threadIdx.y;

    int row = by * TILE_WIDTH + ty;
    int col = bx * TILE_WIDTH + tx;

    int sum = 0;
    for (int i = 0; i < n / TILE_WIDTH; ++i) {
        As[ty][tx] = A[row * n + i * TILE_WIDTH + tx];
        Bs[ty][tx] = B[(i * TILE_WIDTH + ty) * n + col];
        __syncthreads();

        for (int j = 0; j < TILE_WIDTH; ++j) {
            sum += As[ty][j] * Bs[j][tx];
        }
        __syncthreads();
    }

    C[row * n + col] = sum;
}

__host__ void matmul_1(const int *A, const int *B, int *C, unsigned int n,
                       unsigned int block_dim) {
    dim3 dimBlock(block_dim, block_dim);
    dim3 dimGrid(n / block_dim, n / block_dim);
    matmul_kernel<<<dimGrid, dimBlock>>>(A, B, C, n);
    cudaDeviceSynchronize();
}

__host__ void matmul_2(const float *A, const float *B, float *C,
                       unsigned int n, unsigned int block_dim) {
    dim3 dimBlock(block_dim, block_dim);
    dim3 dimGrid(n / block_dim, n / block_dim);
    matmul_kernel<<<dimGrid, dimBlock>>>(A, B, C, n);
    cudaDeviceSynchronize();
}

__host__ void matmul_3(const double *A, const double *B, double *C,
                       unsigned int n, unsigned int block_dim) {
    dim3 dimBlock(block_dim, block_dim);
    dim3 dimGrid(n / block_dim, n / block_dim);
    matmul_kernel<<<dimGrid, dimBlock>>>(A, B, C, n);
    cudaDeviceSynchronize();
}
