#include "scan.cuh"

// Allocates additional memory to help complete the scan.
__device__ float* allocate_scratch_memory(unsigned int n) {
  float* scratch_memory;
  cudaMalloc(&scratch_memory, n * sizeof(float));
  if (scratch_memory == nullptr) {
    return nullptr;
  }
  return scratch_memory;
}

// Copies the input array to the scratch memory, with padding to ensure that the
// array is a multiple of the block size.
__device__ void copy_input_to_scratch_memory(const float* input, float* scratch_memory, unsigned int n, unsigned int threads_per_block) {
  for (unsigned int i = 0; i < n; i++) {
    scratch_memory[i] = input[i];
  }

  // Pad the scratch memory with zeros to ensure that it is a multiple of the
  // block size.
  for (unsigned int i = n; i < (n + threads_per_block - 1) / threads_per_block * threads_per_block; i++) {
    scratch_memory[i] = 0;
  }
}

// Copies the scratch memory back to the output array.
__device__ void copy_scratch_memory_to_output(float* scratch_memory, float* output, unsigned int n) {
  for (unsigned int i = 0; i < n; i++) {
    output[i] = scratch_memory[i];
  }
}

// Performs an inclusive scan on a single block of threads.
__global__ void hillis_steele(float* scratch_memory, unsigned int n, unsigned int threads_per_block) {
  // Each thread computes the prefix sum of the elements in its own block.
  __shared__ float block_prefix_sum[threads_per_block];
  block_prefix_sum[threadIdx.x] = scratch_memory[threadIdx.x];
  for (unsigned int i = 1; i < threads_per_block; i *= 2) {
    __syncthreads();
    if (threadIdx.x >= i) {
      block_prefix_sum[threadIdx.x] += block_prefix_sum[threadIdx.x - i];
    }
  }

  // Each thread copies its prefix sum to the scratch memory at the corresponding
  // index in the global array.
  scratch_memory[threadIdx.x] = block_prefix_sum[threadIdx.x];
}

__host__ void scan(const float* input, float* output, unsigned int n, unsigned int threads_per_block) {
  // Allocate scratch memory.
  float* scratch_memory = allocate_scratch_memory(n);
  if (scratch_memory == nullptr) {
    return;
  }

  // Copy the input array to the scratch memory.
  copy_input_to_scratch_memory(input, scratch_memory, n, threads_per_block);

  // Launch the hillis_steele kernel in a 1D configuration.
  unsigned int blocks_per_grid = (n + threads_per_block - 1) / threads_per_block;
  hillis_steele<<<blocks_per_grid, threads_per_block>>>(scratch_memory, n, threads_per_block);
  cudaDeviceSynchronize();

  // Copy the scratch memory back to the output array.
  copy_scratch_memory_to_output(scratch_memory, output, n);

  // Free the scratch memory.
  cudaFree(scratch_memory);
}
