// task2.cu
#include <iostream>
#include <cstdlib>
#include <ctime>
#include "reduce.cuh"

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " N threads_per_block" << std::endl;
        return 1;
    }

    // Parse command line arguments
    unsigned int N = std::atoi(argv[1]);
    unsigned int threads_per_block = std::atoi(argv[2]);

    // Initialize random seed
    std::srand(static_cast<unsigned int>(std::time(nullptr)));

    // Create and fill an array with random numbers on the host
    float* host_data = new float[N];
    for (unsigned int i = 0; i < N; i++) {
        host_data[i] = static_cast<float>(rand()) / static_cast<float>(RAND_MAX) * 2.0f - 1.0f;
    }

    // Copy the host array to the device
    float *d_input, *d_output;
    cudaMalloc((void**)&d_input, N * sizeof(float));
    cudaMemcpy(d_input, host_data, N * sizeof(float), cudaMemcpyHostToDevice);

    // Determine the number of blocks needed for the first call to reduce_kernel
    unsigned int num_blocks = (N + threads_per_block - 1) / threads_per_block;
    unsigned int num_blocks_orig = num_blocks;

    // Create the output array on the device
    cudaMalloc((void**)&d_output, num_blocks_orig * sizeof(float));

    // Call the reduce function
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    cudaEventRecord(start);
    reduce(&d_input, &d_output, N, threads_per_block);
    cudaEventRecord(stop);

    // Copy the result from the device
    float result;
    cudaMemcpy(&result, d_output, sizeof(float), cudaMemcpyDeviceToHost);

    // Calculate the time taken
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);

    // Clean up
    cudaFree(d_input);
    cudaFree(d_output);
    delete[] host_data;

    // Print the result and time taken
    std::cout << result << std::endl;
    std::cout << milliseconds << std::endl;

    return 0;
}
