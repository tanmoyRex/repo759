/*#include <iostream>
#include <cstddef>
#include "convolution.h"

int main() {
    const std::size_t n = 4;
    const std::size_t m = 3;

    float f[n][n] = {
        {1, 3, 4, 8},
        {6, 5, 2, 4},
        {3, 4, 6, 8},
        {1, 4, 5, 2}
    };

    float omega[m][m] = {
        {0, 0, 1},
        {0, 1, 0},
        {1, 0, 0}
    };

    float g[n][n];

    convolve(&f[0][0], &g[0][0], n, &omega[0][0], m);

    // Print the result
    for (std::size_t i = 0; i < n; i++) {
        for (std::size_t j = 0; j < n; j++) {
            std::cout << g[i][j] << " ";
        }
        std::cout << std::endl;
    }

    return 0;
}*/



#include <iostream>
#include "convolution.h"

int main() {
    // Define the input 4x4 matrix f
    float f[16] = {
        1.0f, 3.0f, 4.0f, 8.0f,
        6.0f, 5.0f, 2.0f, 4.0f,
        3.0f, 4.0f, 6.0f, 8.0f,
        1.0f, 4.0f, 5.0f, 2.0f
    };

    // Define the 3x3 kernel w
    float w[9] = {
        0.0f, 0.0f, 1.0f,
        0.0f, 1.0f, 0.0f,
        1.0f, 0.0f, 0.0f
    };

    // Create an output buffer for the result
    float output[16];

    // Call the convolution function
    convolve(f, output, 4, w, 3);

    // Print the result
    std::cout << "Result of convolution:" << std::endl;
    for (int i = 0; i < 4; ++i) {
        for (int j = 0; j < 4; ++j) {
            std::cout << output[i * 4 + j] << "\t";
        }
        std::cout << std::endl;
    }

    return 0;
}