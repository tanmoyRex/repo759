#include <cstdio>
#include <cuda_runtime.h>

// CUDA kernel to compute the factorial of an integer
__global__ void factorialKernel() {
    int threadId = threadIdx.x + 1; // Thread ID (1 to 8)
    int factorial = 1;

    // Calculate the factorial of the thread ID
    for (int i = 1; i <= threadId; ++i) {
        factorial *= i;
    }

    // Print the result
    printf("%d! = %d\n", threadId, factorial);
}

int main() {
    // Launch the CUDA kernel with 1 block and 8 threads
    factorialKernel<<<1, 8>>>();
    
    // Wait for the kernel to finish printing
    cudaDeviceSynchronize();
    
    return 0;
}