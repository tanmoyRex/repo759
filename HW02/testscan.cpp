#include <iostream>
#include "scan.h"

int main() {
    const std::size_t n = 5;
    float input[n] = {1.0, 2.0, 3.0, 4.0, 5.0};
    float output[n];

    std::cout << "Input Array: ";
    for (std::size_t i = 0; i < n; ++i) {
        std::cout << input[i] << " ";
    }
    std::cout << std::endl;

    scan(input, output, n);

    std::cout << "Output Array (Inclusive Scan): ";
    for (std::size_t i = 0; i < n; ++i) {
        std::cout << output[i] << " ";
    }
    std::cout << std::endl;

    return 0;
}
