#include "stencil.cuh"

__global__ void stencil_kernel(const float* image, const float* mask, float* output, unsigned int n, unsigned int R) {
    extern __shared__ float shared_data[];

    // Compute the global thread index
    int global_idx = blockIdx.x * blockDim.x + threadIdx.x;
    int local_idx = threadIdx.x;

    // Load the mask into shared memory (assuming blockDim.x >= 2 * R + 1)
    if (local_idx < 2 * R + 1) {
        shared_data[local_idx] = mask[local_idx];
    }

    // Synchronize to ensure mask data is fully loaded into shared memory
    __syncthreads();

    float result = 0.0f;
    for (int j = -R; j <= R; ++j) {
        // Calculate the index of the image element needed for computation
        int image_idx = global_idx + j;

        // Check boundaries and use the assumption that image[i] = 1 when i < 0 or i > n - 1
        if (image_idx < 0 || image_idx >= n) {
            result += 1.0f * shared_data[j + R]; // Assuming image[i] = 1
        } else {
            result += image[image_idx] * shared_data[j + R];
        }
    }

    // Store the result in the output array
    if (global_idx < n) {
        output[global_idx] = result;
    }
}

__host__ void stencil(const float* image,
                      const float* mask,
                      float* output,
                      unsigned int n,
                      unsigned int R,
                      unsigned int threads_per_block) {
    // Calculate the number of blocks needed
    int num_blocks = (n + threads_per_block - 1) / threads_per_block;

    // Launch the kernel with dynamic shared memory allocation
    stencil_kernel<<<num_blocks, threads_per_block, sizeof(float) * (2 * R + 1)>>>(
        image, mask, output, n, R);

    // Synchronize to ensure the kernel finishes before returning
    cudaDeviceSynchronize();
}
