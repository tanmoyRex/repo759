#include <iostream>
#include <random>
#include <time.h>
#include "scan.cuh"

using namespace std;

// Creates and fills an array of length n with random float numbers in the range [-1, 1] using managed memory.
__global__ void generate_random_array(float* array, unsigned int n) {
  // Set the seed for the random number generator.
  unsigned int seed = time(NULL);
  mt19937 gen(seed);
  uniform_real_distribution<float> dist(-1.0f, 1.0f);

  // Generate random numbers and fill the array.
  for (unsigned int i = 0; i < n; i++) {
    array[i] = dist(gen);
  }
}

int main(int argc, char** argv) {
  // Check the number of arguments.
  if (argc != 3) {
    cout << "Usage: " << argv[0] << " <array_size> <threads_per_block>" << endl;
    return 1;
  }

  // Get the array size and the number of threads per block from the command line arguments.
  unsigned int n = atoi(argv[1]);
  unsigned int threads_per_block = atoi(argv[2]);

  // Allocate managed memory for the input and output arrays.
  float* input_array;
  float* output_array;
  cudaMallocManaged(&input_array, n * sizeof(float));
  cudaMallocManaged(&output_array, n * sizeof(float));

  // Launch the kernel to generate a random array.
  generate_random_array<<<(n + threads_per_block - 1) / threads_per_block, threads_per_block>>>(input_array, n);
  cudaDeviceSynchronize();

  // Start the timer.
  cudaEvent_t start_event, stop_event;
  cudaEventCreate(&start_event);
  cudaEventRecord(start_event);

  // Call the scan function to compute the inclusive scan.
  scan(input_array, output_array, n, threads_per_block);

  // Stop the timer.
  cudaEventRecord(stop_event);
  cudaEventSynchronize(stop_event);

  // Compute the scan time in milliseconds.
  float scan_time_ms;
  cudaEventElapsedTime(&scan_time_ms, start_event, stop_event);

  // Print the last element of the output array.
  cout << output_array[n - 1] << endl;

  // Print the scan time in milliseconds.
  cout << scan_time_ms << " ms" << endl;

  // Free the managed memory.
  cudaFree(input_array);
  cudaFree(output_array);

  return 0;
}
