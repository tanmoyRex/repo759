#include <stdio.h>
#include <stdlib.h>

#define TILE_WIDTH 16

__global__ void matmul_kernel(const T *A, const T *B, T *C, T n) {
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
        Bs[ty][tx] = B[(i * TILE_WIDTH + ty) * n + col];#include "matmul.cuh"

#include <stdio.h>

// Define the TILE_DIM (tile size) for shared memory and BLOCK_SIZE (block size) for threads per block.
#define TILE_DIM 32
#define BLOCK_SIZE 32

// Device function to perform matrix multiplication for the given data type.
template <typename T>
__device__ void matrixMul(const T* A, const T* B, T* C, int n) {
    int row = blockIdx.y * blockDim.y + threadIdx.y;
    int col = blockIdx.x * blockDim.x + threadIdx.x;

    T sum = 0;

    for (int i = 0; i < n; i++) {
        sum += A[row * n + i] * B[i * n + col];
    }

    C[row * n + col] = sum;
}

// Kernel to perform matrix multiplication using shared memory tiles.
template <typename T>
__global__ void matmul_kernel(const T* A, const T* B, T* C, int n) {
    int bx = blockIdx.x;
    int by = blockIdx.y;

    int tx = threadIdx.x;
    int ty = threadIdx.y;

    __shared__ T As[TILE_DIM][TILE_DIM];
    __shared__ T Bs[TILE_DIM][TILE_DIM];

    int aBegin = n * TILE_DIM * by;
    int aEnd = aBegin + n - 1;
    int aStep = TILE_DIM;

    int bBegin = TILE_DIM * bx;
    int bStep = TILE_DIM * n;

    T Csub = 0;

    for (int a = aBegin, b = bBegin; a <= aEnd; a += aStep, b += bStep) {
        As[ty][tx] = A[a + n * ty + tx];
        Bs[ty][tx] = B[b + n * ty + tx];

        __syncthreads();

        for (int k = 0; k < TILE_DIM; k++) {
            Csub += As[ty][k] * Bs[k][tx];
        }

        __syncthreads();
    }

    int row = by * TILE_DIM + ty;
    int col = bx * TILE_DIM + tx;

    C[row * n + col] = Csub;
}

// Template function for matrix multiplication
template <typename T>
__host__ void matmul(const T *A, const T *B, T *C, unsigned int n, unsigned int block_dim) {
    dim3 threads(block_dim, block_dim);
    dim3 blocks(n / block_dim, n / block_dim);
    matmul_kernel<<<blocks, threads>>>(A, B, C, n);
    cudaDeviceSynchronize(); // For timing purposes
}

// Use template to formulate your answer
__host__ void matmul_1(const int *A, const int *B, int *C, unsigned int n,
                       unsigned int block_dim){
                        matmul(A, B, C, n, block_dim);
                       }
__host__ void matmul_2(const float *A, const float *B, float *C, unsigned int n,
                       unsigned int block_dim){
                        matmul(A, B, C, n, block_dim);
                       }
__host__ void matmul_3(const double *A, const double *B, double *C,
                       unsigned int n, unsigned int block_dim){
                        matmul(A, B, C, n, block_dim);
                       }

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
