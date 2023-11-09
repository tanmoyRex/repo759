#include "cluster.h"
#include <cmath>
#include <iostream>

void cluster(const size_t n, const size_t t, const float *arr,
             const float *centers, float *dists) {
  // Calculate the cache line size (typically 64 bytes)
  const size_t cache_line_size = 64;

  // Calculate the number of elements per cache line
  const size_t elements_per_cache_line = cache_line_size / sizeof(float);

  // Add padding to the dists array to ensure no false sharing
  const size_t padded_size = t * elements_per_cache_line;
  float padded_dists[padded_size] = {0.0};

#pragma omp parallel num_threads(t)
  {
    unsigned int tid = omp_get_thread_num();
    const size_t chunk_size = n / t;
    const size_t start_idx = tid * chunk_size;
    const size_t end_idx = (tid == t - 1) ? n : start_idx + chunk_size;

    for (size_t i = start_idx; i < end_idx; i++) {
      padded_dists[tid * elements_per_cache_line + (i - start_idx)] += std::fabs(arr[i] - centers[tid]);
    }
  }

  // Copy the results from padded_dists back to dists
  for (size_t i = 0; i < t; i++) {
    for (size_t j = 0; j < elements_per_cache_line; j++) {
      dists[i] += padded_dists[i * elements_per_cache_line + j];
    }
  }
}
