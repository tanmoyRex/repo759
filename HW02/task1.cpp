#include <iostream>
#include <cstdlib>
#include <ctime>
#include <chrono>
#include "scan.h"

int main(int argc, char* argv[]) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " <n>" << std::endl;
        return 1;
    }

    // Parse the command line argument for the size of the array (n)
    std::size_t n = std::stoi(argv[1]);

    // Seed the random number generator
    std::srand(static_cast<unsigned int>(std::time(nullptr)));

    // Create an array of n random float numbers between -1.0 and 1.0
    float* input = new float[n];
    for (std::size_t i = 0; i < n; ++i) {
        input[i] = static_cast<float>(std::rand()) / (RAND_MAX / 2.0) - 1.0;
    }

    // Create an array to store the output of the scan
    float* output = new float[n];

    // Measure the time taken by the scan function
    auto start_time = std::chrono::high_resolution_clock::now();
    scan(input, output, n);
    auto end_time = std::chrono::high_resolution_clock::now();
    auto duration_ms = std::chrono::duration_cast<std::chrono::milliseconds>(end_time - start_time);

    // Print the time taken by the scan function in milliseconds
    std::cout << duration_ms.count() << std::endl;

    // Print the first and last elements of the output scanned array
    std::cout << output[0] << std::endl;
    std::cout << output[n - 1] << std::endl;

    // Deallocate memory
    delete[] input;
    delete[] output;

    return 0;
}
