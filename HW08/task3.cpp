#include <iostream>
#include <cstdlib>
#include <ctime>
#include <chrono>
#include "msort.h"

// Function to generate random integers in the range [-1000, 1000]
int getRandomNumber() {
    return (rand() % 2001) - 1000;
}

int main(int argc, char *argv[]) {
    if (argc != 4) {
        std::cerr << "Usage: " << argv[0] << " n t ts" << std::endl;
        return 1;
    }

    int n = std::atoi(argv[1]);
    int t = std::atoi(argv[2]);
    int ts = std::atoi(argv[3]);

    if (n <= 0 || t < 1 || t > 20 || ts < 1) {
        std::cerr << "Invalid input values. n should be a positive integer, t should be in [1, 20], and ts should be greater than or equal to 1." << std::endl;
        return 1;
    }

    // Seed the random number generator
    std::srand(static_cast<unsigned int>(std::time(nullptr)));

    // Create and fill the array with random integers
    int* arr = new int[n];
    for (int i = 0; i < n; ++i) {
        arr[i] = getRandomNumber();
    }

    // Measure the time taken to run the msort function
    auto start_time = std::chrono::high_resolution_clock::now();
    msort(arr, n, ts);
    auto end_time = std::chrono::high_resolution_clock::now();

    // Calculate and print the time in milliseconds
    double elapsed_time_ms = std::chrono::duration<double, std::milli>(end_time - start_time).count();
    std::cout << arr[0] << std::endl;
    std::cout << arr[n - 1] << std::endl;
    std::cout << elapsed_time_ms << std::endl;

    // Clean up and free memory
    delete[] arr;

    return 0;
}
