#include "matmul.h"

void mmul(const float* A, const float* B, float* C, const std::size_t n) {
    // Specify that we want to parallelize the following block of code
    #pragma omp parallel for
    for (std::size_t i = 0; i < n; ++i) {
        for (std::size_t k = 0; k < n; ++k) {
            float Cij = 0.0;
            for (std::size_t j = 0; j < n; ++j) {
                Cij += A[i * n + j] * B[j * n + k];
            }
            C[i * n + k] = Cij;
        }
    }
}
