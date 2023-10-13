#include "matmul.cuh"
#include <iostream>
#include <cstdlib>
#include <ctime>

int main(int argc, char* argv[]) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " <n> <block_dim>" << std::endl;
        return 1;
    }

    unsigned int n = std::atoi(argv[1]);
    unsigned int block_dim = std::atoi(argv[2]);

    if (n <= 0 || block_dim <= 0) {
        std::cerr << "n and block_dim must be positive integers." << std::endl;
        return 1;
    }

    // int

    // Create matrices A, B, and C
    int* A = new int[n * n];
    int* B = new int[n * n];
    int* C = new int[n * n];

    // Fill matrices A and B with random values (you can modify this as needed)
    srand(time(NULL));
    for (unsigned int i = 0; i < n * n; i++) {
        A[i] = rand() % 100;
        B[i] = rand() % 100;
    }

    // Copy matrices to the device
    int* d_A, * d_B, * d_C;
    cudaMalloc((void**)&d_A, sizeof(int) * n * n);
    cudaMalloc((void**)&d_B, sizeof(int) * n * n);
    cudaMalloc((void**)&d_C, sizeof(int) * n * n);

    cudaMemcpy(d_A, A, sizeof(int) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, B, sizeof(int) * n * n, cudaMemcpyHostToDevice);

    // Measure time using CUDA events
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Matrix multiplication for int (matmul_1)
    cudaEventRecord(start);
    matmul_1(d_A, d_B, d_C, n, block_dim);
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    float milliseconds;
    cudaEventElapsedTime(&milliseconds, start, stop);

    cudaMemcpy(C, d_C, sizeof(int) * n * n, cudaMemcpyDeviceToHost);

    // Print the first and last elements of the resulting matrix C
    std::cout << C[0] << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Print the time taken to run the matrix multiplication in milliseconds
    std::cout << milliseconds << std::endl;

    // Clean up
    delete[] A;
    delete[] B;
    delete[] C;
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);


    // float 

        // Create matrices A, B, and C
    float* A = new float[n * n];
    float* B = new float[n * n];
    float* C = new float[n * n];

    // Fill matrices A and B with random values (you can modify this as needed)
    srand(time(NULL));
    for (unsigned int i = 0; i < n * n; i++) {
        A[i] = static_cast<float>(rand()) / RAND_MAX;
        B[i] = static_cast<float>(rand()) / RAND_MAX;
    }

    // Copy matrices to the device
    float* d_A, * d_B, * d_C;
    cudaMalloc((void**)&d_A, sizeof(float) * n * n);
    cudaMalloc((void**)&d_B, sizeof(float) * n * n);
    cudaMalloc((void**)&d_C, sizeof(float) * n * n);

    cudaMemcpy(d_A, A, sizeof(float) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, B, sizeof(float) * n * n, cudaMemcpyHostToDevice);

    // Measure time using CUDA events
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Matrix multiplication for float (matmul_2)
    cudaEventRecord(start);
    matmul_2(d_A, d_B, d_C, n, block_dim);
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    float milliseconds;
    cudaEventElapsedTime(&milliseconds, start, stop);

    cudaMemcpy(C, d_C, sizeof(float) * n * n, cudaMemcpyDeviceToHost);

    // Print the first and last elements of the resulting matrix C
    std::cout << C[0] << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Print the time taken to run the matrix multiplication in milliseconds
    std::cout << milliseconds << std::endl;

    // Clean up
    delete[] A;
    delete[] B;
    delete[] C;
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

    // doubble

        // Create matrices A, B, and C
    double* A = new double[n * n];
    double* B = new double[n * n];
    double* C = new double[n * n];

    // Fill matrices A and B with random values (you can modify this as needed)
    srand(time(NULL));
    for (unsigned int i = 0; i < n * n; i++) {
        A[i] = static_cast<double>(rand()) / RAND_MAX;
        B[i] = static_cast<double>(rand()) / RAND_MAX;
    }

    // Copy matrices to the device
    double* d_A, * d_B, * d_C;
    cudaMalloc((void**)&d_A, sizeof(double) * n * n);
    cudaMalloc((void**)&d_B, sizeof(double) * n * n);
    cudaMalloc((void**)&d_C, sizeof(double) * n * n);

    cudaMemcpy(d_A, A, sizeof(double) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, B, sizeof(double) * n * n, cudaMemcpyHostToDevice);

    // Measure time using CUDA events
    cudaEvent_t start, stop;
    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    // Matrix multiplication for double (matmul_3)
    cudaEventRecord(start);
    matmul_3(d_A, d_B, d_C, n, block_dim);
    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    float milliseconds;
    cudaEventElapsedTime(&milliseconds, start, stop);

    cudaMemcpy(C, d_C, sizeof(double) * n * n, cudaMemcpyDeviceToHost);

    // Print the first and last elements of the resulting matrix C
    std::cout << C[0] << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Print the time taken to run the matrix multiplication in milliseconds
    std::cout << milliseconds << std::endl;

    // Clean up
    delete[] A;
    delete[] B;
    delete[] C;
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

    return 0;
}
