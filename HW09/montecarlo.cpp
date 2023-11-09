#include "montecarlo.h"

#include <stdio.h>
#include <math.h>
#include <errno.h>
#include <fenv.h>

int montecarlo(const size_t n, const float *x, const float *y, const float radius) {
    int incircle = 0;
    // #pragma omp parallel for simd reduction(+:incircle)

    #pragma omp simd
    for (size_t i = 0; i < n; i++) {
        float x_coord = x[i];
        float y_coord = y[i];

        if (powf(x_coord,2) + powf(y_coord,2) <= powf(radius,2) {
            incircle++;
        }

        /* if (x_coord * x_coord + y_coord * y_coord <= radius * radius) {
            incircle++;
        } */
    }

    return 4 * incircle / n;
}