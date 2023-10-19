#include "scan.cuh"

__global__ void hillis_steele(float* input, float* output, unsigned int n, unsigned int threads_per_block) {
  // Each thread computes its own prefix sum.
  unsigned int thread_index = blockIdx.x * blockDim.x + threadIdx.x;
  unsigned int prefix_sum = 0;
  for (unsigned int i = 0; i < thread_index; ++i) {
    prefix_sum += input[i];
  }

  // Each thread writes its prefix sum to the output array.
  output[thread_index] = prefix_sum;

  // Each thread performs a parallel reduction on the output array.
  unsigned int block_size = blockDim.x * threads_per_block;
  for (unsigned int stride = block_size / 2; stride > 0; stride /= 2) {
    if (thread_index < stride) {
      output[thread_index] += output[thread_index + stride];
    }
  }
}

__host__ void scan(const float* input, float* output, unsigned int n, unsigned int threads_per_block) {
  // Allocate temporary memory for the intermediate results of the parallel reduction.
  float* temp = cudaMallocManaged<float>(n);

  // Launch the hillis_steele kernel to compute the prefix sums of the input array.
  hillis_steele<<<dim3(1, n / threads_per_block), dim3(threads_per_block)>>>(input, temp, n, threads_per_block);

  // Launch the hillis_steele kernel again to perform the parallel reduction on the temporary array.
  hillis_steele<<<dim3(1, n / threads_per_block), dim3(threads_per_block)>>>(temp, output, n, threads_per_block);

  // Free the temporary memory.
  cudaFree(temp);
}