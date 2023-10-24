#include "count.cuh"
#include <thrust/sort.h>
#include <thrust/reduce.h>
#include <thrust/device_ptr.h>

void count(const thrust::device_vector<int>& d_in,
           thrust::device_vector<int>& values,
           thrust::device_vector<int>& counts) {
    // Create device vectors for sorted input, keys, and values
    thrust::device_vector<int> d_sorted(d_in);
    thrust::device_vector<int> d_keys(d_in.size());
    thrust::device_vector<int> d_unique_values(d_in.size());

    // Sort the input array
    thrust::sort(d_sorted.begin(), d_sorted.end());

    // Find unique values and count occurrences using reduce_by_key
    thrust::pair<thrust::device_vector<int>::iterator, thrust::device_vector<int>::iterator> end;
    end = thrust::reduce_by_key(
        d_sorted.begin(), d_sorted.end(),
        thrust::make_constant_iterator(1),
        d_keys.begin(),
        counts.begin()
    );

    int num_unique_values = end.first - d_keys.begin();

    // Copy unique values to the output values array
    thrust::copy_if(
        d_sorted.begin(), d_sorted.end(),
        d_keys.begin(),
        d_unique_values.begin(),
        thrust::identity<int>()
    );

    // Resize output vectors to match the number of unique values
    values.resize(num_unique_values);
    counts.resize(num_unique_values);

    // Copy results to the output vectors
    thrust::copy(d_unique_values.begin(), d_unique_values.begin() + num_unique_values, values.begin());
    thrust::copy(counts.begin(), counts.begin() + num_unique_values, counts.begin());
}

// Example usage:
// thrust::device_vector<int> d_in = {3, 5, 1, 2, 3, 1};
// thrust::device_vector<int> values;
// thrust::device_vector<int> counts;
// count(d_in, values, counts);
// Now 'values' and 'counts' contain the unique values and their counts.
