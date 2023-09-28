#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>
#include "vscale.cuh"

// Function to initialize an array with random values in the given range
void initializeArray(float *arr, int size, float minVal, float maxVal) {
    for (int i = 0; i < size; i++) {
        arr[i] = minVal + static_cast<float>(rand()) / static_cast<float>(RAND_MAX / (maxVal - minVal));
    }
}

int main(int argc, char** argv) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " <array_size>" << std::endl;
        return 1;
    }

    int n = atoi(argv[1]);

    // Check if n is valid
    if (n <= 0) {
        std::cerr << "Array size must be a positive integer." << std::endl;
        return 1;
    }

    // Initialize CUDA events for timing
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Allocate host memory for arrays
    float *h_a = new float[n];
    float *h_b = new float[n];

    // Initialize arrays with random values
    srand(static_cast<unsigned int>(time(nullptr)));
    initializeArray(h_a, n, -10.0f, 10.0f);
    initializeArray(h_b, n, 0.0f, 1.0f);

    // Allocate device memory for arrays
    float *d_a, *d_b;
    cudaMalloc((void**)&d_a, n * sizeof(float));
    cudaMalloc((void**)&d_b, n * sizeof(float));

    // Copy data from host to device
    cudaMemcpy(d_a, h_a, n * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(d_b, h_b, n * sizeof(float), cudaMemcpyHostToDevice);

    // Define grid and block dimensions (512 threads per block)
    dim3 grid((n + 511) / 512, 1, 1);
    dim3 block(512, 1, 1);

    // Record the start event
    cudaEventRecord(start);

    // Launch the vscale kernel
    vscale<<<grid, block>>>(d_a, d_b, n);

    // Record the stop event
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    // Calculate the elapsed time
    float elapsedTime;
    cudaEventElapsedTime(&elapsedTime, start, stop);

    // Copy the result back to the host
    cudaMemcpy(h_b, d_b, n * sizeof(float), cudaMemcpyDeviceToHost);

    // Print the execution time in milliseconds
//    std::cout << "Time taken to execute vscale kernel: " << elapsedTime << " ms" << std::endl;
    std::cout << elapsedTime << " ms" << std::endl;

    // Print the first and last elements of the resulting array
    std::cout << h_b[0] << std::endl;
    std::cout << h_b[n - 1] << std::endl;
    // std::cout << "First element of the resulting array: " << h_b[0] << std::endl;
    // std::cout << "Last element of the resulting array: " << h_b[n - 1] << std::endl;

    // Free device and host memory
    cudaFree(d_a);
    cudaFree(d_b);
    delete[] h_a;
    delete[] h_b;

    // Destroy CUDA events
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    return 0;
}
