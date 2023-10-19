#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>

#include "mmul.h"

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n n_tests" << std::endl;
        return 1;
    }

    int n = std::atoi(argv[1]);
    int n_tests = std::atoi(argv[2]);

    // Allocate memory for matrices A, B, and C in managed memory
    float* A, * B, * C;
    cudaMallocManaged(&A, n * n * sizeof(float));
    cudaMallocManaged(&B, n * n * sizeof(float));
    cudaMallocManaged(&C, n * n * sizeof(float));

    // Initialize A and B with random values in the range [-1, 1]
    std::srand(static_cast<unsigned>(std::time(nullptr)));
    for (int i = 0; i < n * n; ++i) {
        A[i] = static_cast<float>(rand()) / static_cast<float>(RAND_MAX) * 2.0f - 1.0f;
        B[i] = static_cast<float>(rand()) / static_cast<float>(RAND_MAX) * 2.0f - 1.0f;
    }

    // Create a cuBLAS handle
    cublasHandle_t handle;
    cublasCreate(&handle);

    // Create CUDA events for timing
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Timing variables
    float total_time = 0.0f;

    // Perform mmul and time n_tests iterations
    for (int i = 0; i < n_tests; ++i) {
        cudaEventRecord(start);
        mmul(handle, A, B, C, n);
        cudaEventRecord(stop);
        cudaEventSynchronize(stop);

        float elapsed_time;
        cudaEventElapsedTime(&elapsed_time, start, stop);
        total_time += elapsed_time;
    }

    // Calculate the average time
    float average_time = total_time / n_tests;

    // Print the result (average time in milliseconds)
    std::cout << average_time << std::endl;

    // Clean up
    cudaFree(A);
    cudaFree(B);
    cudaFree(C);
    cublasDestroy(handle);
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    return 0;
}
