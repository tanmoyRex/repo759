#include <cublas_v2.h>

void mmul(cublasHandle_t handle, const float* A, const float* B, float* C, int n) {
  // Perform the matrix-matrix multiplication using cuBLAS
  cublasSgemm(handle, CUBLAS_OP_N, CUBLAS_OP_N, n, n, n, 1.0f, A, n, B, n, 1.0f, C, n);

  // Synchronize the GPU to ensure that the operation is complete
  cudaDeviceSynchronize();
}
