#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <cuda.h>
#include <curand.h>
#include <curand_kernel.h>

#include "scan.cuh"

__global__ void generate_random_floats(float* output, unsigned int n) {
  // Each thread generates a random float number in the range [-1, 1] and stores it in the output array.
  int thread_id = threadIdx.x + blockIdx.x * blockDim.x;
  curandState_t rng_state;
  curand_init(rng_state, 0, 0, thread_id);
  output[thread_id] = -1.0f + 2.0f * curand_uniform(&rng_state);
}

int main(int argc, char** argv) {
  // Check the number of command line arguments.
  if (argc != 3) {
    printf("Usage: ./task2 n threads_per_block\n");
    return 1;
  }

  // Get the length of the array from the first command line argument.
  unsigned int n = atoi(argv[1]);

  // Get the number of threads per block from the second command line argument.
  unsigned int threads_per_block = atoi(argv[2]);

  // Allocate managed memory for the input and output arrays.
  float* input = nullptr;
  float* output = nullptr;
  cudaMallocManaged(&input, n * sizeof(float));
  cudaMallocManaged(&output, n * sizeof(float));

  // Launch the kernel to generate random float numbers in the input array.
  generate_random_floats<<<n / threads_per_block, threads_per_block>>>(input, n);

  // Start the CUDA event to measure the time taken to run the scan function.
  cudaEvent_t start_event, stop_event;
  cudaEventCreate(&start_event);
  cudaEventCreate(&stop_event);
  cudaEventRecord(start_event, 0);

  // Call the scan function to compute the inclusive scan of the input array.
  scan(input, output, n, threads_per_block);

  // Stop the CUDA event.
  cudaEventRecord(stop_event, 0);

  // Wait for the scan function to finish.
  cudaEventSynchronize(stop_event);

  // Compute the time taken to run the scan function in milliseconds.
  float scan_time_ms;
  cudaEventElapsedTime(&scan_time_ms, start_event, stop_event);

  // Print the last element of the output array.
  printf("%f\n", output[n - 1]);

  // Print the time taken to run the scan function in milliseconds.
  printf("%f\n", scan_time_ms);

  // Free the managed memory allocated for the input and output arrays.
  cudaFree(input);
  cudaFree(output);

  return 0;
}
