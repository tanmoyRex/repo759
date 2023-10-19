#include "mmul.h"
#include <cublas_v2.h>

void mmul(cublasHandle_t handle, const float* A, const float* B, float* C, int n) {
    // Define the constants for the GEMM operation
    const float alpha = 1.0f;
    const float beta = 1.0f;

    // Perform GEMM using cuBLAS
    cublasSgemm(handle, CUBLAS_OP_N, CUBLAS_OP_N, n, n, n, &alpha, A, n, B, n, &beta, C, n);

    cudaDeviceSynchronize();
}
