#include <iostream>
#include <cstdlib>
#include <ctime>
#include <chrono>
#include "matmul.h"

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n t" << std::endl;
        return 1;
    }

    int n = std::atoi(argv[1]);  // Dimension of the square matrices
    int t = std::atoi(argv[2]);  // Number of threads

    if (n <= 0 || t <= 0 || t > 20) {
        std::cerr << "Invalid input. n and t should be positive integers, and t should be in the range [1, 20]." << std::endl;
        return 1;
    }

    // Seed the random number generator
    std::srand(static_cast<unsigned int>(std::time(nullptr)));

    // Create and fill matrices A and B with random float values
    float* A = new float[n * n];
    float* B = new float[n * n];
    for (int i = 0; i < n * n; ++i) {
        A[i] = static_cast<float>(std::rand()) / RAND_MAX;
        B[i] = static_cast<float>(std::rand()) / RAND_MAX;
    }

    // Allocate memory for the result matrix C
    float* C = new float[n * n];

    // Measure the time taken to run the mmul function
    auto start_time = std::chrono::high_resolution_clock::now();

    // Perform the matrix multiplication in parallel with t threads
    mmul(A, B, C, n);

    auto end_time = std::chrono::high_resolution_clock::now();
    auto elapsed_time = std::chrono::duration_cast<std::chrono::milliseconds>(end_time - start_time).count();

    // Print the first and last elements of C
    std::cout << C[0] << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Print the time taken in milliseconds
    std::cout << static_cast<double>(elapsed_time) / 1000.0 << std::endl;

    // Clean up allocated memory
    delete[] A;
    delete[] B;
    delete[] C;

    return 0;
}
