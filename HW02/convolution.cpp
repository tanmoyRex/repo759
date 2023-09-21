#include "convolution.h"

void convolve(const float *image, float *output, std::size_t n, const float *mask, std::size_t m) {
    // Calculate the radius of the mask (assuming it's square)
    std::size_t radius = m / 2;

    // Iterate over the output image
    for (std::size_t x = 0; x < n; x++) {
        for (std::size_t y = 0; y < n; y++) {
            float sum = 0.0f;

            // Iterate over the mask
            for (std::size_t i = 0; i < m; i++) {
                for (std::size_t j = 0; j < m; j++) {
                    // Calculate the corresponding position in the input image
                    std::size_t input_x = x + i - radius;
                    std::size_t input_y = y + j - radius;

                    // Check if the position is within the bounds of the input image
                    if (input_x >= 0 && input_x < n && input_y >= 0 && input_y < n) {
                        // If it's within bounds, multiply with the mask and add to the sum
                        sum += image[input_x * n + input_y] * mask[i * m + j];
                    } else {
                        // If it's outside bounds, assume padding (1 for edges, 0 for corners)
                        if (input_x < 0) input_x = 0;
                        if (input_x >= n) input_x = n - 1;
                        if (input_y < 0) input_y = 0;
                        if (input_y >= n) input_y = n - 1;
                        
                        sum += image[input_x * n + input_y] * mask[i * m + j];
                    }
                }
            }

            // Store the result in the output image
            output[x * n + y] = sum;
        }
    }
}
