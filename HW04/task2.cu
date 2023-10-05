#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>

#include "stencil.cuh"

// Function to fill an array with random values in the range [-1, 1]
void fillRandom(float* arr, int size) {
    for (int i = 0; i < size; i++) {
        arr[i] = static_cast<float>(rand()) / (RAND_MAX / 2.0f) - 1.0f;
    }
}

int main(int argc, char** argv) {
    if (argc != 4) {
        std::cerr << "Usage: " << argv[0] << " n R threads_per_block" << std::endl;
        return 1;
    }

    // Parse command line arguments
    int n = std::atoi(argv[1]);
    int R = std::atoi(argv[2]);
    int threads_per_block = std::atoi(argv[3]);

    // Check for valid arguments
    if (n <= 0 || R < 0 || threads_per_block <= 0) {
        std::cerr << "Invalid input values." << std::endl;
        return 1;
    }

    // Allocate and initialize host arrays
    float* host_image = new float[n];
    float* host_mask = new float[2 * R + 1];
    float* host_output = new float[n];

    srand(static_cast<unsigned int>(time(nullptr))); // Seed for random number generation
    fillRandom(host_image, n);
    fillRandom(host_mask, 2 * R + 1);

    // Allocate device memory and transfer data
    float* device_image, *device_mask, *device_output;
    cudaMalloc((void**)&device_image, sizeof(float) * n);
    cudaMalloc((void**)&device_mask, sizeof(float) * (2 * R + 1));
    cudaMalloc((void**)&device_output, sizeof(float) * n);

    cudaMemcpy(device_image, host_image, sizeof(float) * n, cudaMemcpyHostToDevice);
    cudaMemcpy(device_mask, host_mask, sizeof(float) * (2 * R + 1), cudaMemcpyHostToDevice);

    // Call the stencil function and measure execution time
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    cudaEventRecord(start);
    stencil(device_image, device_mask, device_output, n, R, threads_per_block);
    cudaEventRecord(stop);

    cudaEventSynchronize(stop);
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);

    // Transfer the result back to the host
    cudaMemcpy(host_output, device_output, sizeof(float) * n, cudaMemcpyDeviceToHost);

    // Print the last element of the output array and execution time
    std::cout << host_output[n - 1] << std::endl;
    std::cout << milliseconds << std::endl;

    // Clean up
    delete[] host_image;
    delete[] host_mask;
    delete[] host_output;
    cudaFree(device_image);
    cudaFree(device_mask);
    cudaFree(device_output);

    return 0;
}
