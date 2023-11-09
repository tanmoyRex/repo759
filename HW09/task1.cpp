#include "cluster.h"
#include <iostream>
#include <random>
#include <algorithm>
#include <chrono>
#include <cstdlib>
#include <cstring>

int main(int argc, char *argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: ./task1 n t" << std::endl;
        return 1;
    }

    const size_t n = std::atoi(argv[1]);
    const size_t t = std::atoi(argv[2]);

    // Seed the random number generator for reproducibility
    std::default_random_engine generator(0);
    std::uniform_real_distribution<float> distribution(0.0, static_cast<float>(n));

    // Create and fill the array arr with random numbers
    std::vector<float> arr(n);
    for (size_t i = 0; i < n; i++) {
        arr[i] = distribution(generator);
    }

    // Sort the array arr
    std::sort(arr.begin(), arr.end());

    // Create and fill the array centers
    std::vector<float> centers(t);
    for (size_t i = 0; i < t; i++) {
        centers[i] = (2 * i + 1) * n / (2 * t);
    }

    // Create and initialize the array dists with zeros
    std::vector<float> dists(t, 0.0);

    // Call the cluster function and measure the time taken
    auto start_time = std::chrono::high_resolution_clock::now();
    cluster(n, t, arr.data(), centers.data(), dists.data());
    auto end_time = std::chrono::high_resolution_clock::now();
    std::chrono::duration<double> elapsed_seconds = end_time - start_time;

    // Find the maximum distance and its partition ID
    float max_distance = 0.0;
    int max_partition_id = 0;
    for (size_t i = 0; i < t; i++) {
        if (dists[i] > max_distance) {
            max_distance = dists[i];
            max_partition_id = static_cast<int>(i);
        }
    }

    // Print the results
    std::cout << max_distance << std::endl;
    std::cout << max_partition_id << std::endl;
    std::cout << elapsed_seconds.count() * 1000 << std::endl;

    return 0;
}
