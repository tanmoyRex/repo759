#include "count.cuh"
#include <thrust/sort.h>
#include <thrust/reduce.h>
#include <thrust/device_ptr.h>
#include <thrust/iterator/counting_iterator.h>

void count(const thrust::device_vector<int>& d_in,
           thrust::device_vector<int>& values,
           thrust::device_vector<int>& counts) {
    // Sort the input array
    thrust::device_vector<int> d_sorted = d_in;
    thrust::sort(d_sorted.begin(), d_sorted.end());

    // Find the number of unique values
    int num_unique = thrust::distance(d_sorted.begin(), thrust::unique(d_sorted.begin(), d_sorted.end()));

    // Resize the values and counts vectors
    values.resize(num_unique);
    counts.resize(num_unique);

    // Use reduce_by_key to count occurrences
    thrust::reduce_by_key(
        d_sorted.begin(), d_sorted.end(),
        thrust::constant_iterator<int>(1),
        values.begin(),
        counts.begin()
    );
}

// Example usage:
// thrust::device_vector<int> d_in = ...; // Fill with data
// thrust::device_vector<int> values;
// thrust::device_vector<int> counts;
// count(d_in, values, counts);
