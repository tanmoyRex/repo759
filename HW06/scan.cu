#include "scan.cuh"

__global__ void hillis_steele(const float* input, float* output, unsigned int n, unsigned int threads_per_block) {
  // Each thread computes the prefix sum of a subarray of the input array.
  int thread_id = threadIdx.x + blockIdx.x * blockDim.x;
  int stride = threads_per_block;
  float sum = 0;
  for (int i = thread_id; i < n; i += stride) {
    sum += input[i];
    output[i] = sum;
  }

  // Each thread computes the prefix sum of the prefix sums of its subarray and the subarray of the thread to its left.
  stride /= 2;
  for (int i = thread_id - stride; i >= 0; i -= stride) {
    output[i] += output[i + stride];
  }
}

__host__ void scan(const float* input, float* output, unsigned int n, unsigned int threads_per_block) {
  // If n is not a multiple of threads_per_block, we need to allocate a temporary array to store the prefix sums of the last subarray.
  float* temp = nullptr;
  if (n % threads_per_block != 0) {
    temp = new float[threads_per_block];
  }

  // Launch the Hillis-Steele kernel to compute the scan of the input array.
  hillis_steele<<<n / threads_per_block, threads_per_block>>>(input, output, n, threads_per_block);

  // If n is not a multiple of threads_per_block, we need to copy the prefix sums of the last subarray from the temporary array to the output array.
  if (n % threads_per_block != 0) {
    memcpy(&output[n - threads_per_block], temp, threads_per_block * sizeof(float));
  }

  // If we allocated a temporary array, delete it.
  if (temp != nullptr) {
    delete[] temp;
  }
}
