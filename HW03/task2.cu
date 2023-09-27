#include <iostream>
#include <cstdlib>
#include <ctime>
#include <cuda_runtime.h>

// Kernel function to perform ax + y computation
__global__ void computeKernel(int* dA, int a) {
    int idx = threadIdx.x + blockIdx.x * blockDim.x;
    dA[idx] = a * threadIdx.x + blockIdx.x;
}

int main() {
    const int arraySize = 16; // int Array Size
    const int blockSize = 8; //Thereads
    const int numBlocks = 2; //Blocks
    int a;

    // Allocate host and device memory
    int hA[arraySize];
    int* dA;

    // Initialize CUDA
    cudaError_t cudaStatus;

    // Generate a random value for 'a'
    srand(static_cast<unsigned int>(time(nullptr)));
    a = rand() % 10; // Generate a random integer between 0 and 9

    // Allocate memory on the device
    cudaStatus = cudaMalloc((void**)&dA, arraySize * sizeof(int));
    if (cudaStatus != cudaSuccess) {
        std::cerr << "cudaMalloc failed: " << cudaGetErrorString(cudaStatus) << std::endl;
        return 1;
    }

    // Launch the kernel
    computeKernel<<<numBlocks, blockSize>>>(dA, a);

    // Check for kernel launch errors
    cudaStatus = cudaGetLastError();
    if (cudaStatus != cudaSuccess) {
        std::cerr << "Kernel launch failed: " << cudaGetErrorString(cudaStatus) << std::endl;
        return 1;
    }

    // Copy the results back from the device to the host
    cudaStatus = cudaMemcpy(hA, dA, arraySize * sizeof(int), cudaMemcpyDeviceToHost);
    if (cudaStatus != cudaSuccess) {
        std::cerr << "cudaMemcpy failed: " << cudaGetErrorString(cudaStatus) << std::endl;
        return 1;
    }

    // Print the results
    std::cout << "Resulting array values: ";
    for (int i = 0; i < arraySize; i++) {
        std::cout << hA[i] << " ";
    }
    std::cout << std::endl;

    // Free device memory
    cudaFree(dA);

    return 0;
}
