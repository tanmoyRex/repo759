#include <iostream>
#include <random>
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

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_real_distribution<float> dis(0.0, 1.0);

  for (int i = 0; i < n * n; ++i) {
      A[i] = dis(gen);
      B[i] = dis(gen);
      C[i] = dis(gen);
  }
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
    mmul(handle, A, B, C, n);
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

  // Delete the matrices A, B, and C
  delete[] A;
  delete[] B;
  delete[] C;

  return 0;
}
