#include <iostream>
#include <chrono>
#include <random>
#include "montecarlo.h"

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " n t\n";
        return 1;
    }

    const size_t n = std::stoi(argv[1]);
    const int t = std::stoi(argv[2]);
    const float radius = 1.0f;

    // Create and fill arrays x and y with random floats in the range [-radius, radius]
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_real_distribution<float> dis(-radius, radius);

    float* x = new float[n];
    float* y = new float[n];

    for (size_t i = 0; i < n; ++i) {
        x[i] = dis(gen);
        y[i] = dis(gen);
    }

    // Call the montecarlo function and measure the time taken
    auto start_time = std::chrono::high_resolution_clock::now();
    int incircle = montecarlo(n, x, y, radius);
    auto end_time = std::chrono::high_resolution_clock::now();
    auto duration_ms = std::chrono::duration_cast<std::chrono::microseconds>(end_time - start_time).count() / 1000.0;

    // Print the estimated value of pi and the time taken
    double pi = 4.0 * incircle / n;
    std::cout << pi << '\n';
    std::cout << duration_ms << '\n';

    // Clean up
    delete[] x;
    delete[] y;

    return 0;
}