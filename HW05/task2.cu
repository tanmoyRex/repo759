// task2.cu
#include "reduce.cuh"
#include <iostream>
#include <cstdlib>
#include <ctime>

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " N threads_per_block" << std::endl;
        return 1;
    }

    // Parse command-line arguments
    unsigned int N = std::atoi(argv[1]);
    unsigned int threads_per_block = std::atoi(argv[2]);

    // Check for valid input values
    if (N <= 0 || threads_per_block <= 0) {
        std::cerr << "Invalid input values. N and threads_per_block must be positive integers." << std::endl;
        return 1;
    }

    // Allocate and initialize the host array with random numbers
    float* host_array = new float[N];
    std::srand(static_cast<unsigned int>(std::time(nullptr)));
    for (unsigned int i = 0; i < N; ++i) {
        host_array[i] = static_cast<float>(rand()) / static_cast<float>(RAND_MAX) * 2.0f - 1.0f;
    }

    // Allocate device memory for the input and output arrays
    float *d_input, *d_output;
    cudaMalloc((void**)&d_input, sizeof(float) * N);
    cudaMalloc((void**)&d_output, sizeof(float));

    // Copy the host array to the device
    cudaMemcpy(d_input, host_array, sizeof(float) * N, cudaMemcpyHostToDevice);

    // Call the reduce function and measure time
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    cudaEventRecord(start);
    reduce(&d_input, &d_output, N, threads_per_block);
    cudaEventRecord(stop);

    cudaEventSynchronize(stop);
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);

    // Copy the result back to the host
    float result = 0;
    cudaMemcpy(&result, d_output, sizeof(float), cudaMemcpyDeviceToHost);

    // Print the result and time taken
    std::cout << result << std::endl;
    std::cout << milliseconds << std::endl;

    // Clean up
    cudaFree(d_input);
    cudaFree(d_output);
    delete[] host_array;

    return 0;
}
