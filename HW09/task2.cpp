#include <iostream>
#include <ctime>
#include <cstdlib>
#include <chrono>
#include "montecarlo.h"

#include <stdio.h>
#include <math.h>
#include <errno.h>
#include <fenv.h>

int main(int argc, char *argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n t" << std::endl;
        return 1;
    }

    const size_t n = std::atoi(argv[1]);
    const int t = std::atoi(argv[2]);

    if (n <= 0 || t < 1 || t > 10) {
        std::cerr << "Invalid input. n must be a positive integer, and t must be in the range [1, 10]." << std::endl;
        return 1;
    }

    const float radius = 1.0;

    // Allocate and fill arrays x and y with random values
    float *x = new float[n];
    float *y = new float[n];

    // Seed the random number generator
    std::srand(static_cast<unsigned>(std::time(nullptr)));

    for (size_t i = 0; i < n; i++) {
        x[i] = static_cast<float>(2.0 * radius * std::rand() / RAND_MAX - radius);
        y[i] = static_cast<float>(2.0 * radius * std::rand() / RAND_MAX - radius);
    }

    // Measure execution time
    auto start_time = std::chrono::high_resolution_clock::now();
    int incircle = montecarlo(n, x, y, radius);
    auto end_time = std::chrono::high_resolution_clock::now();
    double execution_time = std::chrono::duration_cast<std::chrono::milliseconds>(end_time - start_time).count();

    // Estimate π
    double estimated_pi = 4.0 * incircle / n;

    // Print the results
    std::cout << std::fixed;
    std::cout.precision(4);
    std::cout << estimated_pi << std::endl;
    std::cout.precision(3);
    std::cout << execution_time / 1000.0 << std::endl;

    // Clean up allocated memory
    delete[] x;
    delete[] y;

    return 0;
}
