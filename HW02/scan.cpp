#include "scan.h"

void scan(const float *arr, float *output, std::size_t n) {
    if (n == 0) {
        // No elements to scan
        return;
    }

    output[0] = arr[0];  // The first element remains the same

    for (std::size_t i = 1; i < n; ++i) {
        output[i] = output[i - 1] + arr[i];
    }
}
