#include "montecarlo.h"
#include <cmath>
#include <random>

int montecarlo(const size_t n, const float *x, const float *y, const float radius) {
    size_t incircle = 0;

    #pragma omp parallel for reduction(+:incircle)
    for (size_t i = 0; i < n; ++i) {
        float x_coord = x[i];
        float y_coord = y[i];
        if (std::sqrt(x_coord * x_coord + y_coord * y_coord) <= radius) {
            incircle++;
        }
    }

    return incircle;
}