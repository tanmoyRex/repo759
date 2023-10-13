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
    int* iA = new int[n * n];
    int* iB = new int[n * n];
    int* iC = new int[n * n];

    // Fill matrices A and B with random values (you can modify this as needed)
    srand(time(NULL));
    for (unsigned int i = 0; i < n * n; i++) {
        iA[i] = rand() % 100;
        iB[i] = rand() % 100;
    }

    // Copy matrices to the device
    int* id_A, * id_B, * id_C;
    cudaMalloc((void**)&id_A, sizeof(int) * n * n);
    cudaMalloc((void**)&id_B, sizeof(int) * n * n);
    cudaMalloc((void**)&id_C, sizeof(int) * n * n);

    cudaMemcpy(id_A, iA, sizeof(int) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(id_B, iB, sizeof(int) * n * n, cudaMemcpyHostToDevice);

    // Measure time using CUDA events
    cudaEvent_t istart, istop;
    cudaEventCreate(&istart);
    cudaEventCreate(&istop);

    // Matrix multiplication for int (matmul_1)
    cudaEventRecord(istart);
    matmul_1(id_A, id_B, id_C, n, block_dim);
    cudaEventRecord(istop);
    cudaEventSynchronize(istop);

    float imilliseconds;
    cudaEventElapsedTime(&imilliseconds, istart, istop);

    cudaMemcpy(iC, id_C, sizeof(int) * n * n, cudaMemcpyDeviceToHost);

    // Print the first and last elements of the resulting matrix C
    std::cout << iC[0] << std::endl;
    std::cout << iC[n * n - 1] << std::endl;

    // Print the time taken to run the matrix multiplication in milliseconds
    std::cout << imilliseconds << std::endl;

    // Clean up
    delete[] iA;
    delete[] iB;
    delete[] iC;
    cudaFree(id_A);
    cudaFree(id_B);
    cudaFree(id_C);


    // float 

        // Create matrices A, B, and C
    float* fA = new float[n * n];
    float* fB = new float[n * n];
    float* fC = new float[n * n];

    // Fill matrices A and B with random values (you can modify this as needed)
    srand(time(NULL));
    for (unsigned int i = 0; i < n * n; i++) {
        fA[i] = static_cast<float>(rand()) / RAND_MAX;
        fB[i] = static_cast<float>(rand()) / RAND_MAX;
    }

    // Copy matrices to the device
    float* fd_A, * fd_B, * fd_C;
    cudaMalloc((void**)&fd_A, sizeof(float) * n * n);
    cudaMalloc((void**)&fd_B, sizeof(float) * n * n);
    cudaMalloc((void**)&fd_C, sizeof(float) * n * n);

    cudaMemcpy(fd_A, fA, sizeof(float) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(fd_B, fB, sizeof(float) * n * n, cudaMemcpyHostToDevice);

    // Measure time using CUDA events
    cudaEvent_t fstart, fstop;
    cudaEventCreate(&fstart);
    cudaEventCreate(&fstop);

    // Matrix multiplication for float (matmul_2)
    cudaEventRecord(fstart);
    matmul_2(fd_A, fd_B, fd_C, n, block_dim);
    cudaEventRecord(fstop);
    cudaEventSynchronize(fstop);

    float fmilliseconds;
    cudaEventElapsedTime(&fmilliseconds, fstart, fstop);

    cudaMemcpy(fC, fd_C, sizeof(float) * n * n, cudaMemcpyDeviceToHost);

    // Print the first and last elements of the resulting matrix C
    std::cout << fC[0] << std::endl;
    std::cout << fC[n * n - 1] << std::endl;

    // Print the time taken to run the matrix multiplication in milliseconds
    std::cout << fmilliseconds << std::endl;

    // Clean up
    delete[] fA;
    delete[] fB;
    delete[] fC;
    cudaFree(fd_A);
    cudaFree(fd_B);
    cudaFree(fd_C);

    // doubble

        // Create matrices A, B, and C
    double* dA = new double[n * n];
    double* dB = new double[n * n];
    double* dC = new double[n * n];

    // Fill matrices A and B with random values (you can modify this as needed)
    srand(time(NULL));
    for (unsigned int i = 0; i < n * n; i++) {
        dA[i] = static_cast<double>(rand()) / RAND_MAX;
        dB[i] = static_cast<double>(rand()) / RAND_MAX;
    }

    // Copy matrices to the device
    double* dd_A, * dd_B, * dd_C;
    cudaMalloc((void**)&dd_A, sizeof(double) * n * n);
    cudaMalloc((void**)&dd_B, sizeof(double) * n * n);
    cudaMalloc((void**)&dd_C, sizeof(double) * n * n);

    cudaMemcpy(dd_A, dA, sizeof(double) * n * n, cudaMemcpyHostToDevice);
    cudaMemcpy(dd_B, dB, sizeof(double) * n * n, cudaMemcpyHostToDevice);

    // Measure time using CUDA events
    cudaEvent_t dstart, dstop;
    cudaEventCreate(&dstart);
    cudaEventCreate(&dstop);

    // Matrix multiplication for double (matmul_3)
    cudaEventRecord(dstart);
    matmul_3(dd_A, dd_B, dd_C, n, block_dim);
    cudaEventRecord(dstop);
    cudaEventSynchronize(dstop);

    float dmilliseconds;
    cudaEventElapsedTime(&dmilliseconds, dstart, dstop);

    cudaMemcpy(dC, dd_C, sizeof(double) * n * n, cudaMemcpyDeviceToHost);

    // Print the first and last elements of the resulting matrix C
    std::cout << dC[0] << std::endl;
    std::cout << dC[n * n - 1] << std::endl;

    // Print the time taken to run the matrix multiplication in milliseconds
    std::cout << dmilliseconds << std::endl;

    // Clean up
    delete[] dA;
    delete[] dB;
    delete[] dC;
    cudaFree(dd_A);
    cudaFree(dd_B);
    cudaFree(dd_C);

    return 0;
}
