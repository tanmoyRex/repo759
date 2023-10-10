#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>
#include "matmul.cuh"

// Function to generate random matrices
template <typename T>
void generate_random_matrix(T *matrix, unsigned int n) {
    for (unsigned int i = 0; i < n * n; i++) {
        matrix[i] = static_cast<T>(rand() % 100); // Modify range as needed
    }
}

int main(int argc, char *argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n block_dim" << std::endl;
        return 1;
    }

    unsigned int n = atoi(argv[1]);
    unsigned int block_dim = atoi(argv[2]);

    // Check for valid input
    if (n <= 0 || block_dim <= 0) {
        std::cerr << "Invalid input. Both n and block_dim must be positive integers." << std::endl;
        return 1;
    }

    // Initialize CUDA events for timing
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Allocate memory for matrices A, B, and C
    int *h_A = new int[n * n];
    int *h_B = new int[n * n];
    int *h_C = new int[n * n];

    // Generate random matrices A and B
    generate_random_matrix(h_A, n);
    generate_random_matrix(h_B, n);

    // Perform matrix multiplication for each type (int, float, double)
    for (int i = 1; i <= 3; i++) {
        // Copy data to device
        int *d_A, *d_B, *d_C;
        cudaMalloc((void **)&d_A, sizeof(int) * n * n);
        cudaMalloc((void **)&d_B, sizeof(int) * n * n);
        cudaMalloc((void **)&d_C, sizeof(int) * n * n);

        cudaMemcpy(d_A, h_A, sizeof(int) * n * n, cudaMemcpyHostToDevice);
        cudaMemcpy(d_B, h_B, sizeof(int) * n * n, cudaMemcpyHostToDevice);

        // Start timing
        cudaEventRecord(start);

        // Call the appropriate matrix multiplication function
        switch (i) {
            case 1:
                matmul_1(d_A, d_B, d_C, n, block_dim);
                break;
            case 2:
                matmul_2(d_A, d_B, d_C, n, block_dim);
                break;
            case 3:
                matmul_3(d_A, d_B, d_C, n, block_dim);
                break;
        }

        // Stop timing and calculate elapsed time
        cudaEventRecord(stop);
        cudaEventSynchronize(stop);
        float milliseconds = 0;
        cudaEventElapsedTime(&milliseconds, start, stop);

        // Copy the result back to host
        cudaMemcpy(h_C, d_C, sizeof(int) * n * n, cudaMemcpyDeviceToHost);

        // Print the first and last elements of the result matrix
        std::cout << h_C[0] << std::endl;
        std::cout << h_C[n * n - 1] << std::endl;

        // Print the time taken in milliseconds
        std::cout << milliseconds << std::endl;

        // Free device memory
        cudaFree(d_A);
        cudaFree(d_B);
        cudaFree(d_C);
    }

    // Free host memory
    delete[] h_A;
    delete[] h_B;
    delete[] h_C;

    // Destroy CUDA events
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    return 0;
}
