#include <iostream>
#include <vector>
#include <ctime>
#include "matmul.h"

int main() {
    const unsigned int n = 1024; // Change this to your desired matrix size

    // Generate random matrices A and B of dimension n x n
    std::vector<double> A(n * n);
    std::vector<double> B(n * n);
    for (unsigned int i = 0; i < n * n; ++i) {
        A[i] = static_cast<double>(rand()) / RAND_MAX; // Random values between 0 and 1
        B[i] = static_cast<double>(rand()) / RAND_MAX;
    }

    // Matrix C to store the result
    std::vector<double> C(n * n);

    // Measure and print the execution time for mmul1
    clock_t start_time = clock();
    mmul1(&A[0], &B[0], &C[0], n);
    clock_t end_time = clock();
    double execution_time_mmul1 = static_cast<double>(end_time - start_time) / CLOCKS_PER_SEC * 1000.0;

    // Print the last element of C from mmul1
    std::cout << n << std::endl;
    std::cout << execution_time_mmul1 << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Measure and print the execution time for mmul2
    start_time = clock();
    mmul2(&A[0], &B[0], &C[0], n);
    end_time = clock();
    double execution_time_mmul2 = static_cast<double>(end_time - start_time) / CLOCKS_PER_SEC * 1000.0;

    // Print the last element of C from mmul2
    std::cout << execution_time_mmul2 << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Measure and print the execution time for mmul3
    start_time = clock();
    mmul3(&A[0], &B[0], &C[0], n);
    end_time = clock();
    double execution_time_mmul3 = static_cast<double>(end_time - start_time) / CLOCKS_PER_SEC * 1000.0;

    // Print the last element of C from mmul3
    std::cout << execution_time_mmul3 << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    // Convert A and B to row-major order for mmul4
    std::vector<double> A_row_major(A);
    std::vector<double> B_row_major(B);

    // Measure and print the execution time for mmul4
    start_time = clock();
    mmul4(A_row_major, B_row_major, &C[0], n);
    end_time = clock();
    double execution_time_mmul4 = static_cast<double>(end_time - start_time) / CLOCKS_PER_SEC * 1000.0;

    // Print the last element of C from mmul4
    std::cout << execution_time_mmul4 << std::endl;
    std::cout << C[n * n - 1] << std::endl;

    return 0;
}
