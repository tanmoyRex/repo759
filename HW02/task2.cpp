#include <iostream>
#include <ctime>
#include <cstdlib>
#include "convolution.h"

// Function to generate a random float between min and max
float randomFloat(float min, float max) {
    return (static_cast<float>(rand()) / RAND_MAX) * (max - min) + min;
}

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n m" << std::endl;
        return 1;
    }

    // Parse command line arguments for n and m
    int n = std::atoi(argv[1]);
    int m = std::atoi(argv[2]);

    // Check for valid input
    if (n <= 0 || m <= 0) {
        std::cerr << "Invalid input. Both n and m must be greater than 0." << std::endl;
        return 1;
    }

    // Seed the random number generator
    srand(static_cast<unsigned>(time(nullptr)));

    // Create an n×n image matrix and initialize with random values between -10.0 and 10.0
    float* image = new float[n * n];
    for (int i = 0; i < n * n; ++i) {
        image[i] = randomFloat(-10.0f, 10.0f);
    }

    // Create an m×m mask matrix and initialize with random values between -1.0 and 1.0
    float* mask = new float[m * m];
    for (int i = 0; i < m * m; ++i) {
        mask[i] = randomFloat(-1.0f, 1.0f);
    }

    // Create an output buffer for the result
    float* output = new float[n * n];

    // Measure the execution time of the convolve function
    clock_t start_time = clock();
    convolve(image, output, n, mask, m);
    clock_t end_time = clock();

    // Calculate execution time in milliseconds
    double elapsed_time = static_cast<double>(end_time - start_time) / CLOCKS_PER_SEC * 1000;

    // Print the time taken by the convolve function in milliseconds
    std::cout << elapsed_time << std::endl;

    // Print the first and last elements of the resulting convolved array
    std::cout << output[0] << std::endl;
    std::cout << output[n * n - 1] << std::endl;

    // Deallocate memory
    delete[] image;
    delete[] mask;
    delete[] output;

    return 0;
}