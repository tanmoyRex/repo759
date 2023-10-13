#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>

#include "matmul.cuh"

void fillMatrixi(int *matrix, int n) {
    for (int i = 0; i < n * n; ++i) {
        matrix[i] = rand() % 10;
    }
}

void fillMatrixf(float *matrix, int n) {
    for (int i = 0; i < n * n; ++i) {
        matrix[i] = rand() % 10;
    }
}

void fillMatrixd(double *matrix, int n) {
    for (int i = 0; i < n * n; ++i) {
        matrix[i] = rand() % 10;
    }
}

int main(int argc, char **argv) {
    if (argc != 3) {
        printf("Usage: %s n block_dim\n", argv[0]);
        return 1;
    }

    int n = atoi(argv[1]);
    int block_dim = atoi(argv[2]);

// int
    int *iA, *iB, *iC;
    cudaMallocManaged(&iA, n * n * sizeof(int));
    cudaMallocManaged(&iB, n * n * sizeof(int));
    cudaMallocManaged(&iC, n * n * sizeof(int));

    fillMatrixi(iA, n);
    fillMatrixi(iB, n);

    cudaEvent_t istart, istop;
    cudaEventCreate(&istart);
    cudaEventCreate(&istop);

    cudaEventRecord(istart);
    matmul_1(iA, iB, iC, n, block_dim);
    cudaEventRecord(istop);

    cudaEventSynchronize(istop);
    float imilliseconds = 0;
    cudaEventElapsedTime(&imilliseconds, istart, istop);

    printf("First element of C: %d\n", iC[0]);
    printf("Last element of C: %d\n", iC[n * n - 1]);
    printf("Time taken: %.2f ms\n", imilliseconds);

    cudaFree(iA);
    cudaFree(iB);
    cudaFree(iC);

// float
    float *fA, *fB, *fC;
    cudaMallocManaged(&fA, n * n * sizeof(float));
    cudaMallocManaged(&fB, n * n * sizeof(float));
    cudaMallocManaged(&fC, n * n * sizeof(float));

    fillMatrixf(fA, n);
    fillMatrixf(fB, n);

    cudaEvent_t fstart, fstop;
    cudaEventCreate(&fstart);
    cudaEventCreate(&fstop);

    cudaEventRecord(fstart);
    matmul_2(fA, fB, fC, n, block_dim);
    cudaEventRecord(fstop);

    cudaEventSynchronize(fstop);
    float fmilliseconds = 0;
    cudaEventElapsedTime(&fmilliseconds, fstart, fstop);

    printf("First element of C: %f\n", fC[0]);
    printf("Last element of C: %f\n", fC[n * n - 1]);
    printf("Time taken: %.2f ms\n", fmilliseconds);

    cudaFree(fA);
    cudaFree(fB);
    cudaFree(fC);

// double
    double *dA, *dB, *dC;
    cudaMallocManaged(&dA, n * n * sizeof(double));
    cudaMallocManaged(&dB, n * n * sizeof(double));
    cudaMallocManaged(&dC, n * n * sizeof(double));

    fillMatrixd(dA, n);
    fillMatrixd(dB, n);

    cudaEvent_t dstart, dstop;
    cudaEventCreate(&dstart);
    cudaEventCreate(&dstop);

    cudaEventRecord(dstart);
    matmul_3(dA, dB, dC, n, block_dim);
    cudaEventRecord(dstop);

    cudaEventSynchronize(dstop);
    float dmilliseconds = 0;
    cudaEventElapsedTime(&dmilliseconds, dstart, dstop);

    printf("First element of C: %f\n", dC[0]);
    printf("Last element of C: %f\n", dC[n * n - 1]);
    printf("Time taken: %.2f ms\n", dmilliseconds);

    cudaFree(dA);
    cudaFree(dB);
    cudaFree(dC);


    return 0;
}
