#include "convolution.h"

void convolve(const float *image, float *output, std::size_t n, const float *mask, std::size_t m) {
    // Calculate the offset for the mask center.
    std::size_t maskCenter = (m -1)/ 2;

    for (std::size_t i = 0; i < n; ++i) {
        for (std::size_t j = 0; j < n; ++j) {
            float result = 0.0f;

            for (std::size_t p = 0; p < m; ++p) {
                for (std::size_t q = 0; q < m; ++q) {
                    // Calculate the corresponding image index.
                    std::size_t x = i + p - maskCenter;
                    std::size_t y = j + q - maskCenter;

                    // Check if the pixel is outside the image boundaries.
                    if (x < 0 || x >= n || y < 0 || y >= n) {
                        // Pad with ones for edge pixels.
                        result += 1.0f * mask[p * m + q];
                    } else if (x >= 0 && x < n && y >= 0 && y < n){
                        // Use the image pixel value.
                        result += image[x * n + y] * mask[p * m + q];
                    } else {
                        result += 0.0f * mask[p * m + q];}
                }
            }

            output[i * n + j] = result;
        }
    }
}