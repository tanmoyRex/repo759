// task1.cu

#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>
#include "matmul.cuh"

// Function to initialize a matrix with random values in the range [-1, 1]
void initializeMatrix(float* matrix, size_t n) {
    for (size_t i = 0; i < n * n; ++i) {
        matrix[i] = static_cast<float>(rand()) / (static_cast<float>(RAND_MAX / 2)) - 1.0f;
    }
}

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " <n> <threads_per_block>\n";
        return 1;
    }

    const size_t n = std::atoi(argv[1]);
    const unsigned int threads_per_block = std::atoi(argv[2]);

    // Allocate host memory for matrices A, B, and C
    float* h_A = new float[n * n];
    float* h_B = new float[n * n];
    float* h_C = new float[n * n];

    // Initialize matrices A and B with random values
    std::srand(static_cast<unsigned int>(std::time(nullptr)));
    initializeMatrix(h_A, n);
    initializeMatrix(h_B, n);

    // Allocate device memory for matrices A, B, and C
    float* d_A, *d_B, *d_C;
    cudaMalloc((void**)&d_A, sizeof(float) * n * n);
    cudaMalloc((void**)&d_B, sizeof(float) * n * n);
    cudaMalloc((void**)&d_C, sizeof(float) * n * n);

    // Copy matrices A and B from host to device
    cudaMemcpy(d_A, h_A, sizeof(float) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, h_B, sizeof(float) * n * n, cudaMemcpyHostToDevice);

    // Call the matmul function and measure execution time
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);
    cudaEventRecord(start);

    matmul(d_A, d_B, d_C, n, threads_per_block);

    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    // Copy the result matrix C from device to host
    cudaMemcpy(h_C, d_C, sizeof(float) * n * n, cudaMemcpyDeviceToHost);

    // Print the last element of the resulting matrix C
    std::cout << h_C[n * n - 1] << std::endl;

    // Calculate and print the execution time in milliseconds
    float milliseconds = 0.0f;
    cudaEventElapsedTime(&milliseconds, start, stop);
    std::cout << milliseconds << " ms" << std::endl;

    // Free allocated memory
    delete[] h_A;
    delete[] h_B;
    delete[] h_C;
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

    return 0;
}
