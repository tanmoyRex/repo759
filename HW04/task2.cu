#include <iostream>
#include <random>
#include <vector>
#include <ctime>
#include <cstdlib>
#include <cuda_runtime.h>

#include "stencil.cuh" // Include the stencil functions

// Function to generate random numbers between -1 and 1
void generateRandomData(float* data, int size) {
    std::random_device entropy_source;
    std::mt19937 generator(entropy_source());
    std::uniform_real_distribution<float> dist(-1.0f, 1.0f);

    for (int i = 0; i < size; ++i) {
        data[i] = dist(generator);
    }
}

int main(int argc, char** argv) {
    if (argc != 4) {
        std::cerr << "Usage: " << argv[0] << " n R threads_per_block" << std::endl;
        return 1;
    }

    const int n = std::atoi(argv[1]);
    const int R = std::atoi(argv[2]);
    const int threads_per_block = std::atoi(argv[3]);

    if (n <= 0 || R < 0 || threads_per_block <= 0) {
        std::cerr << "Invalid input values. All values must be positive integers." << std::endl;
        return 1;
    }

    // Host arrays
    std::vector<float> host_image(n);
    std::vector<float> host_output(n);
    std::vector<float> host_mask(2 * R + 1);

    // Device arrays
    float* device_image;
    float* device_output;
    float* device_mask;

    // Allocate memory on the device
    cudaMalloc((void**)&device_image, n * sizeof(float));
    cudaMalloc((void**)&device_output, n * sizeof(float));
    cudaMalloc((void**)&device_mask, (2 * R + 1) * sizeof(float));

    // Generate random data for image and mask
    generateRandomData(host_image.data(), n);
    generateRandomData(host_mask.data(), 2 * R + 1);

    // Copy data from host to device
    cudaMemcpy(device_image, host_image.data(), n * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(device_mask, host_mask.data(), (2 * R + 1) * sizeof(float), cudaMemcpyHostToDevice);

    // Call the stencil function
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    cudaEventRecord(start);
    stencil(device_image, device_mask, device_output, n, R, threads_per_block);
    cudaEventRecord(stop);

    // Synchronize and calculate the elapsed time
    cudaDeviceSynchronize();

    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);

    // Copy the result back to the host
    cudaMemcpy(host_output.data(), device_output, n * sizeof(float), cudaMemcpyDeviceToHost);

    // Print the last element of the resulting output array
    std::cout << host_output[n - 1] << std::endl;

    // Print the time taken to execute the stencil function in milliseconds
    std::cout << milliseconds << std::endl;

    // Free device memory
    cudaFree(device_image);
    cudaFree(device_output);
    cudaFree(device_mask);

    return 0;
}