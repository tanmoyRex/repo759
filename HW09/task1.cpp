#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <chrono>
#include <omp.h>

// Function to calculate the distance
float calculate_distance(std::vector<float>& arr, int start, int end, float center) {
    float distance = 0.0;
    for (int i = start; i < end; i++) {
        distance += std::abs(arr[i] - center);
    }
    return distance;
}

int main(int argc, char* argv[]) {
    // Parse command line arguments
    int n = std::stoi(argv[1]);
    int t = std::stoi(argv[2]);

    // Seed the random number generator for reproducibility
    std::default_random_engine generator(0);
    std::uniform_real_distribution<float> distribution(0.0, static_cast<float>(n));

    // Create and fill the array arr with random numbers
    std::vector<float> arr(n);
    for (size_t i = 0; i < n; i++) {
        arr[i] = distribution(generator);
    }

    // Sort the array
    std::sort(arr.begin(), arr.end());

    // Create and fill the array centers
    std::vector<float> centers(t);
    for (int i = 0; i < t; i++) {
        centers[i] = static_cast<float>((2 * i + 1) * n) / (2 * t);
    }

    // Create and initialize with zeros an array dists
    std::vector<float> dists(t, 0.0);

    // Start timing
    auto start_time = std::chrono::high_resolution_clock::now();

    // Call the cluster function and save the output distances to the dists array
    #pragma omp parallel for num_threads(t)
    for (int i = 0; i < t; i++) {
        dists[i] = calculate_distance(arr, i * n / t, (i + 1) * n / t, centers[i]);
    }

    // End timing
    auto end_time = std::chrono::high_resolution_clock::now();
    std::chrono::duration<double, std::milli> elapsed = end_time - start_time;

    // Calculate the maximum distance in the dists array
    auto max_it = std::max_element(dists.begin(), dists.end());
    float max_distance = *max_it;

    // Find the partition ID (the thread number) that has the maximum distance
    int max_id = std::distance(dists.begin(), max_it);

    // Print the maximum distance, partition ID, and time taken
    std::cout << max_distance << std::endl;
    std::cout << max_id << std::endl;
    std::cout << elapsed.count() << std::endl;

    return 0;
}