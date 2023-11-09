#include "montecarlo.h"
#include <cmath>
#include <random>

int montecarlo(const size_t n, const float *x, const float *y, const float radius) {
    size_t incircle = 0;

    //#pragma omp parallel for reduction(+:incircle)
    for (size_t i = 0; i < n; ++i) {
        float dist = sqrt(x[i] * x[i] + y[i] * y[i]);
        if (dist <= radius) {
            incircle++;
        }
    }

    return 4.0 * incircle / n;
}