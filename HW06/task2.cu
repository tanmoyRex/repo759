#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>
#include "scan.cuh"

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n threads_per_block" << std::endl;
        return 1;
    }

    int n = std::atoi(argv[1]);
    int threads_per_block = std::atoi(argv[2]);

    // Allocate managed memory for input and output arrays
    float* input = nullptr;
    float* output = nullptr;
    cudaMallocManaged(&input, n * sizeof(float));
    cudaMallocManaged(&output, n * sizeof(float));

    // Fill the input array with random float numbers in the range [-1, 1]
    std::srand(static_cast<unsigned int>(std::time(nullptr)));
    for (int i = 0; i < n; i++) {
        input[i] = static_cast<float>(rand()) / RAND_MAX * 2 - 1;
    }

    // Create CUDA events for timing
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Record the start event
    cudaEventRecord(start);

    // Call the scan function to compute the inclusive scan
    scan(input, output, n, threads_per_block);
    cudaDeviceSynchronize();

    // Record the stop event
    cudaEventRecord(stop);

    // Calculate the time taken in milliseconds
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);

    // Print the last element of the output array
    std::cout << output[n - 1] << std::endl;

    // Print the time taken in milliseconds
    std::cout << milliseconds << std::endl;

    // Free managed memory
    cudaFree(input);
    cudaFree(output);

    // Destroy CUDA events
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    return 0;
}
