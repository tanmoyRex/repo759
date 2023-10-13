#include <iostream>
#include <ctime>
#include <cstdlib>
#include <cuda_runtime.h>

#include "matmul.cuh"

// Function to fill a matrix with random values
template <typename T>
void fillMatrix(T* matrix, unsigned int n) {
    for (unsigned int i = 0; i < n; ++i) {
        for (unsigned int j = 0; j < n; ++j) {
            matrix[i * n + j] = static_cast<T>(rand() % 100); // Fill with random values (0-99)
        }
    }
}

int main(int argc, char** argv) {
    if (argc != 3) {
        std::cerr << "Usage: ./task1 n block_dim" << std::endl;
        return 1;
    }

    const unsigned int n = std::stoi(argv[1]);
    const unsigned int block_dim = std::stoi(argv[2]);

    // Initialize random number generator
    srand(static_cast<unsigned>(time(nullptr)));

    // Allocate memory for matrices A, B, and C
    float* d_A, *d_B, *d_C;
    cudaMalloc((void**)&d_A, n * n * sizeof(float)); // Change int to float
    cudaMalloc((void**)&d_B, n * n * sizeof(float)); // Change int to float
    cudaMalloc((void**)&d_C, n * n * sizeof(float)); // Change int to float

    // Host matrices
    float* h_A = new float[n * n]; // Change int to float
    float* h_B = new float[n * n]; // Change int to float
    float* h_C = new float[n * n]; // Change int to float

    // Fill matrices A and B with random values
    fillMatrix(h_A, n);
    fillMatrix(h_B, n);

    // Copy matrices A and B to device memory
    cudaMemcpy(d_A, h_A, n * n * sizeof(float), cudaMemcpyHostToDevice); // Change int to float
    cudaMemcpy(d_B, h_B, n * n * sizeof(float), cudaMemcpyHostToDevice); // Change int to float

    // Perform matrix multiplication for each type
    cudaEvent_t start, stop;
    float elapsedTime;

    // matmul_1
    cudaEventCreate(&start);
    cudaEventCreate(&stop);
    cudaEventRecord(start, 0);
    matmul_1(d_A, d_B, d_C, n, block_dim);
    cudaEventRecord(stop, 0);
    cudaEventSynchronize(stop);
    cudaEventElapsedTime(&elapsedTime, start, stop);
    cudaMemcpy(h_C, d_C, n * n * sizeof(float), cudaMemcpyDeviceToHost); // Change int to float
    std::cout << h_C[0] << std::endl;
    std::cout << h_C[n * n - 1] << std::endl;
    std::cout << elapsedTime << " ms" << std::endl;

    // matmul_2
    cudaEventCreate(&start);
    cudaEventCreate(&stop);
    cudaEventRecord(start, 0);
    matmul_2(d_A, d_B, d_C, n, block_dim);
    cudaEventRecord(stop, 0);
    cudaEventSynchronize(stop);
    cudaEventElapsedTime(&elapsedTime, start, stop);
    cudaMemcpy(h_C, d_C, n * n * sizeof(float), cudaMemcpyDeviceToHost); // Change int to float
    std::cout << h_C[0] << std::endl;
    std::cout << h_C[n * n - 1] << std::endl;
    std::cout << elapsedTime << " ms" << std::endl;

    // matmul_3
    cudaEventCreate(&start);
    cudaEventCreate(&stop);
    cudaEventRecord(start, 0);
    matmul_3(d_A, d_B, d_C, n, block_dim);
    cudaEventRecord(stop, 0);
    cudaEventSynchronize(stop);
    cudaEventElapsedTime(&elapsedTime, start, stop);
    cudaMemcpy(h_C, d_C, n * n * sizeof(float), cudaMemcpyDeviceToHost); // Change int to float
    std::cout << h_C[0] << std::endl;
    std::cout << h_C[n * n - 1] << std::endl;
    std::cout << elapsedTime << " ms" << std::endl;

    // Clean up
    delete[] h_A;
    delete[] h_B;
    delete[] h_C;
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

    return 0;
}
