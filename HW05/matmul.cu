//Prob 1

#include "matmul.cuh"

// Define a constant for block dimension
const unsigned int BLOCK_DIM = 16; // You can adjust this as needed

__global__ void matmul_kernel(const int *A, const int *B, int *C, unsigned int n) {
    // Calculate the global indices for the thread
    unsigned int row = blockIdx.y * blockDim.y + threadIdx.y;
    unsigned int col = blockIdx.x * blockDim.x + threadIdx.x;

    // Shared memory for tiles of A and B
    __shared__ int tileA[BLOCK_DIM][BLOCK_DIM];
    __shared__ int tileB[BLOCK_DIM][BLOCK_DIM];

    int sum = 0;

    // Loop over tiles
    for (unsigned int i = 0; i < n / BLOCK_DIM; i++) {
        // Load tiles into shared memory
        tileA[threadIdx.y][threadIdx.x] = A[row * n + i * BLOCK_DIM + threadIdx.x];
        tileB[threadIdx.y][threadIdx.x] = B[(i * BLOCK_DIM + threadIdx.y) * n + col];
        
        // Synchronize threads to make sure tiles are loaded
        __syncthreads();

        // Compute the dot product of the tiles
        for (unsigned int k = 0; k < BLOCK_DIM; k++) {
            sum += tileA[threadIdx.y][k] * tileB[k][threadIdx.x];
        }

        // Synchronize threads before loading the next tiles
        __syncthreads();
    }

    // Write the result to the output matrix C
    C[row * n + col] = sum;
}

// Helper function to launch the kernel
template <typename T>
void launch_matmul_kernel(const T *d_A, const T *d_B, T *d_C, unsigned int n) {
    dim3 dimGrid(n / BLOCK_DIM, n / BLOCK_DIM);
    dim3 dimBlock(BLOCK_DIM, BLOCK_DIM);

    matmul_kernel<<<dimGrid, dimBlock>>>(d_A, d_B, d_C, n);
    cudaDeviceSynchronize();
}

template <typename T>
__host__ void matmul(const T *A, const T *B, T *C, unsigned int n) {
    T *d_A, *d_B, *d_C;

    // Allocate memory on the GPU
    cudaMalloc((void **)&d_A, sizeof(T) * n * n);
    cudaMalloc((void **)&d_B, sizeof(T) * n * n);
    cudaMalloc((void **)&d_C, sizeof(T) * n * n);

    // Copy data from host to device
    cudaMemcpy(d_A, A, sizeof(T) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, B, sizeof(T) * n * n, cudaMemcpyHostToDevice);

    // Launch the kernel
    launch_matmul_kernel(d_A, d_B, d_C, n);

    // Copy the result back to host
    cudaMemcpy(C, d_C, sizeof(T) * n * n, cudaMemcpyDeviceToHost);

    // Free GPU memory
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);
}

template <>
__host__ void matmul(const int *A, const int *B, int *C, unsigned int n) {
    launch_matmul_kernel(A, B, C, n);
}

template <>
__host__ void matmul(const float *A, const float *B, float *C, unsigned int n) {
    launch_matmul_kernel(A, B, C, n);
}

template <>
__host__ void matmul(const double *A, const double *B, double *C, unsigned int n) {
    launch_matmul_kernel(A, B, C, n);
}
