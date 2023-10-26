#include <iostream>
#include <thrust/host_vector.h>
#include <thrust/device_vector.h>
#include <thrust/generate.h>
#include <thrust/sort.h>
#include <thrust/functional.h>
#include <thrust/iterator/counting_iterator.h>
#include <thrust/copy.h>
#include <thrust/execution_policy.h>
#include <thrust/sequence.h>
#include <thrust/for_each.h>

#include "count.cuh"

int main(int argc, char* argv[]) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " n" << std::endl;
        return 1;
    }

    int n = std::stoi(argv[1]);

    // Create a host vector filled with random integers in the range [0, 500]
    thrust::host_vector<int> h_in(n);
    thrust::generate(h_in.begin(), h_in.end(), []() { return rand() % 501; });

    // Copy the host vector to a device vector
    thrust::device_vector<int> d_in = h_in;

    // Allocate device vectors for values and counts
    thrust::device_vector<int> values;
    thrust::device_vector<int> counts;

    values.resize(500); // Maximum possible unique values
    counts.resize(500); // Corresponding counts

    thrust::fill(values.begin(), values.end(), 0);
    thrust::fill(counts.begin(), counts.end(), 1);

    // Timing variables
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Start the timer
    cudaEventRecord(start);

    // Call your count function
    count(d_in, values, counts);

    // Stop the timer
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    // Print the last elements of values and counts
    int last_value = values.back();
    int last_count = counts.back();
    std::cout << last_value << std::endl;
    std::cout << last_count << std::endl;

    // Calculate and print the time taken in milliseconds
    float milliseconds = 0;
    cudaEventElapsedTime(&milliseconds, start, stop);
    std::cout << milliseconds << std::endl;

    // Clean up events
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    return 0;
}
