
#include <iostream>
#include <cuda.h>
#include "scan.cuh"
#include <curand.h>
#include <curand_kernel.h>


int main(int argc, char** argv) {
  // Check the number of command line arguments.
  if (argc != 3) {
    std::cerr << "Usage: " << argv[0] << " <n> <threads per block>" << std::endl;
    return 1;
  }

  // Parse the command line arguments.
  unsigned int n = std::stoi(argv[1]);
  unsigned int threads_per_block = std::stoi(argv[2]);

  // Allocate memory for the input and output arrays.
  float* input = cudaMallocManaged<float>(n);
  float* output = cudaMallocManaged<float>(n);

  // Fill the input array with random float numbers in the range [-1, 1].
  cudaMemset(input, 0, n * sizeof(float));
  cudaMemcpyHtoD(input, input, n * sizeof(float));

  // Start the CUDA timer.
  cudaEvent_t start_event, stop_event;
  cudaEventCreate(&start_event);
  cudaEventRecord(start_event);

  // Call the scan function to compute the inclusive scan of the input array.
  scan(input, output, n, threads_per_block);

  // Stop the CUDA timer.
  cudaEventRecord(stop_event);
  cudaEventSynchronize(stop_event);

  // Get the time elapsed in milliseconds.
  float elapsed_time_ms;
  cudaEventElapsedTime(&elapsed_time_ms, start_event, stop_event);

  // Print the last element of the output array.
  std::cout << output[n - 1] << std::endl;

  // Print the time taken to run the full scan function in milliseconds.
  std::cout << elapsed_time_ms << std::endl;

  // Free the memory allocated for the input and output arrays.
  cudaFree(input);
  cudaFree(output);

  return 0;
}
