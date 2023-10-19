#include <iostream>
#include <cublas_v2.h>
#include "mmul.h"

using namespace std;

int main(int argc, char** argv) {
  // Check if the correct number of command line arguments are provided
  if (argc != 3) {
    cout << "Usage: ./task1 n n_tests" << endl;
    cout << "Where n is the matrix size and n_tests is the number of tests to run" << endl;
    return 1;
  }

  // Get the matrix size and number of tests from the command line arguments
  int n = stoi(argv[1]);
  int n_tests = stoi(argv[2]);

  // Create three n×n matrices, A, B, and C, stored in column-major order in managed memory with random float numbers in the range [-1, 1]
  const float* A = new float[n * n];
  const float* B = new float[n * n];
  float* C = new float[n * n];

  srand(time(NULL));
  for (int i = 0; i < n * n; i++) {
    A[i] = -1.0f + (2.0f * rand()) / RAND_MAX;
    B[i] = -1.0f + (2.0f * rand()) / RAND_MAX;
    C[i] = 0.0f;
  }

  // Create temporary copies of the A and B matrices
  float* A_temp = new float[n * n];
  float* B_temp = new float[n * n];

  // Copy the values of the A and B matrices to the temporary copies
  memcpy(A_temp, A, sizeof(float) * n * n);
  memcpy(B_temp, B, sizeof(float) * n * n);

  // Create a cuBLAS handle
  cublasHandle_t handle;
  cublasCreate(&handle);

  // Measure the average time taken by a single call to mmul in milliseconds using CUDA events
  cudaEvent_t start_event, stop_event;
  float total_time = 0.0f;

  cudaEventCreate(&start_event);
  cudaEventCreate(&stop_event);

  for (int i = 0; i < n_tests; i++) {
    cudaEventRecord(start_event, 0);
    mmul(handle, A_temp, B_temp, C, n);
    cudaEventRecord(stop_event, 0);
    cudaEventSynchronize(stop_event);

    // Calculate the time taken for a single call to mmul in milliseconds
    float time = 0.0f;
    cudaEventElapsedTime(&time, start_event, stop_event);

    total_time += time;
  }

  // Calculate the average time taken for a single call to mmul in milliseconds
  float average_time = total_time / n_tests;

  // Print the average time taken for a single call to mmul in milliseconds
  cout << average_time << endl;

  // Destroy the cuBLAS handle
  cublasDestroy(handle);

  // Delete the matrices A, B, C, A_temp, and B_temp
  delete[] A;
  delete[] B;
  delete[] C;
  delete[] A_temp;
  delete[] B_temp;

  return 0;
}
