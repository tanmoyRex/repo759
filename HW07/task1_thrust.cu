#include <iostream>
#include <thrust/host_vector.h>
#include <thrust/device_vector.h>
#include <thrust/reduce.h>
#include <thrust/generate.h>
#include <thrust/random.h>
#include <thrust/copy.h>
#include <thrust/sort.h>
#include <thrust/execution_policy.h>
#include <cuda_runtime.h>

int main(int argc, char* argv[]) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " n" << std::endl;
        return 1;
    }

    int n = std::stoi(argv[1]);

    // Create host_vector and fill with random float numbers
    thrust::host_vector<float> host_vector(n);
    thrust::default_random_engine rng;
    thrust::uniform_real_distribution<float> dist(-1.0, 1.0);
    thrust::generate(host_vector.begin(), host_vector.end(), [&]() { return dist(rng); });

    // Copy host_vector to device_vector
    thrust::device_vector<float> device_vector = host_vector;

    // Start CUDA event timer
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);
    cudaEventRecord(start);

    // Perform reduction using Thrust
    float result = thrust::reduce(device_vector.begin(), device_vector.end());

    // Stop CUDA event timer
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    // Calculate and print the time taken in milliseconds
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);
    std::cout << result << std::endl;
    std::cout << milliseconds << std::endl;

    // Cleanup
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    return 0;
}
