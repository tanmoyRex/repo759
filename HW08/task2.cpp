#include <iostream>
#include <random>
#include <ctime>
#include <chrono>
#include "convolution.h"

// Function to generate a random float between min and max
float generateRandomFloat(float min, float max) {
    static std::mt19937 gen(std::time(0));
    std::uniform_real_distribution<float> dist(min, max);
    return dist(gen);
}

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n t" << std::endl;
        return 1;
    }

    int n = std::stoi(argv[1]); // Size of the n x n matrix
    int t = std::stoi(argv[2]); // Number of threads

    if (n <= 0 || t <= 0 || t > 20) {
        std::cerr << "Invalid input values. n and t should be positive integers, and t should be in the range [1, 20]." << std::endl;
        return 1;
    }

    // Create and fill the image matrix with random float numbers between -10.0 and 10.0
    float* image = new float[n * n];
    for (int i = 0; i < n * n; ++i) {
        image[i] = generateRandomFloat(-10.0f, 10.0f);
    }

    // Create a 3x3 mask matrix with random float numbers between -1.0 and 1.0
    float mask[9];
    for (int i = 0; i < 9; ++i) {
        mask[i] = generateRandomFloat(-1.0f, 1.0f);
    }

    // Create an output matrix to store the result
    float* output = new float[n * n];

    // Measure the time taken to run the convolution function
    auto start = std::chrono::high_resolution_clock::now();
    omp_set_num_threads(t); // Set the number of threads
    convolve(image, output, n, mask, 3); // Apply convolution
    auto end = std::chrono::high_resolution_clock::now();
    auto duration = std::chrono::duration_cast<std::chrono::milliseconds>(end - start);

    // Print the first and last elements of the resulting output array
    std::cout << output[0] << std::endl;
    std::cout << output[n * n - 1] << std::endl;

    // Print the time taken to run the convolve function in milliseconds
    std::cout << duration.count() / 1000.0 << std::endl;

    // Clean up memory
    delete[] image;
    delete[] output;

    return 0;
}
