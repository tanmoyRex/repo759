#include <iostream>
#include <ctime>
#include <cstdlib>
#include "convolve.h"

int main(int argc, char* argv[]) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " <n>" << std::endl;
        return 1;
    }

    // Parse the size 'n' from the command line argument
    int n = std::atoi(argv[1]);

    // Check if 'n' is positive
    if (n <= 0) {
        std::cerr << "Please provide a positive integer for 'n'." << std::endl;
        return 1;
    }

    // Create and fill the image matrix
    float* image = new float[n * n];
    for (int i = 0; i < n * n; i++) {
        image[i] = static_cast<float>(-10.0 + static_cast <float> (rand()) / (static_cast <float> (RAND_MAX / 20.0)));
    }

    // Create and fill the mask matrix
    int m = 3;
    float* mask = new float[m * m];
    for (int i = 0; i < m * m; i++) {
        mask[i] = static_cast <float> (rand()) / (static_cast <float> (RAND_MAX / 2.0)) - 1.0;
    }

    // Allocate memory for the output matrix
    float* output = new float[n * n];

    // Perform convolution and measure time taken
    double start_time = omp_get_wtime();
    convolve(image, output, n, mask, m);
    double end_time = omp_get_wtime();
    double execution_time = (end_time - start_time) * 1000.0; // in milliseconds

    // Print the execution time
    std::cout << execution_time << std::endl;

    // Clean up memory
    delete[] image;
    delete[] mask;
    delete[] output;

    return 0;
}
