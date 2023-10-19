// task2.cu
#include "scan.cuh"
#include <iostream>
#include <ctime>
#include <cuda_runtime.h>

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n threads_per_block" << std::endl;
        return 1;
    }

    int n = std::atoi(argv[1]);
    int threads_per_block = std::atoi(argv[2]);

    float* input = new float[n];
    float* output = new float[n];

    // Fill the input array with random numbers in the range [-1, 1]
    for (int i = 0; i < n; i++) {
        input[i] = static_cast<float>(rand()) / RAND_MAX * 2 - 1;
    }

    // Allocate and transfer data to the GPU
    float* d_input;
    float* d_output;
    cudaMalloc(&d_input, n * sizeof(float));
    cudaMalloc(&d_output, n * sizeof(float));
    cudaMemcpy(d_input, input, n * sizeof(float), cudaMemcpyHostToDevice);

    // Start timing
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);
    cudaEventRecord(start);

    // Call the scan function
    scan(d_input, d_output, n, threads_per_block);

    // Stop timing
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);

    // Copy the result back to the host
    cudaMemcpy(output, d_output, n * sizeof(float), cudaMemcpyDeviceToHost);

    // Print the last element of the array containing the output
    std::cout << output[n - 1] << std::endl;

    // Print the time taken to run the scan function in milliseconds
    std::cout << milliseconds << std::endl;

    // Clean up
    delete[] input;
    delete[] output;
    cudaFree(d_input);
    cudaFree(d_output);

    return 0;
}
