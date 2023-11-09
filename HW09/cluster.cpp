#include "cluster.h"
#include <cmath>
#include <iostream>
#include <stdio.h>
#include <math.h>
#include <errno.h>
#include <fenv.h>

// Define a struct with padding to avoid false sharing
struct PaddedFloat {
    alignas(std::hardware_destructive_interference_size) float value;
};

void cluster(const size_t n, const size_t t, const float *arr,
             const float *centers, float *dists) {
    // Create a padded array to store the distances
    PaddedFloat* paddedDists = new PaddedFloat[t];
    for (size_t i = 0; i < t; i++) {
        paddedDists[i].value = dists[i];
    }

#pragma omp parallel num_threads(t)
    {
        unsigned int tid = omp_get_thread_num();
#pragma omp for
        for (size_t i = 0; i < n; i++) {
            paddedDists[tid].value += std::fabs(arr[i] - centers[tid]);
        }
    }

    // Copy the results back to the original array
    for (size_t i = 0; i < t; i++) {
        dists[i] = paddedDists[i].value;
    }

    delete[] paddedDists;
}