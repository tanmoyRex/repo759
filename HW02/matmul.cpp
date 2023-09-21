// matmul.cpp

#include "matmul.h"
#include <vector>

void mmul1(const double* A, const double* B, double* C, const unsigned int n) {
    // Loop through the rows of C
    for (unsigned int i = 0; i < n; ++i) {
        // Loop through the columns of C
        for (unsigned int j = 0; j < n; ++j) {
            // Initialize the result for Cij to 0
            double Cij = 0.0;
            
            // Perform the dot product of the ith row of A with the jth column of B
            for (unsigned int k = 0; k < n; ++k) {
                Cij += A[i * n + k] * B[k * n + j];
            }
            
            // Store the result in the C array
            C[i * n + j] = Cij;
        }
    }
}

void mmul2(const double* A, const double* B, double* C, const unsigned int n) {
    // Loop through the rows of C
    for (unsigned int i = 0; i < n; ++i) {
        // Loop through the columns of C
        for (unsigned int k = 0; k < n; ++k) {
            // Initialize the result for Cij to 0
            double Cij = 0.0;
            
            // Perform the dot product of the ith row of A with the kth column of B
            for (unsigned int j = 0; j < n; ++j) {
                Cij += A[i * n + j] * B[j * n + k];
            }
            
            // Store the result in the C array
            C[i * n + k] = Cij;
        }
    }
}

void mmul3(const double* A, const double* B, double* C, const unsigned int n) {
    // Loop through the rows of C
    for (unsigned int i = 0; i < n; ++i) {
        // Loop through the columns of C
        for (unsigned int j = 0; j < n; ++j) {
            // Initialize the result for Cij to 0
            double Cij = 0.0;

            // Perform the dot product of the ith row of A with the jth column of B
            for (unsigned int k = 0; k < n; ++k) {
                Cij += A[i * n + k] * B[k * n + j];
            }

            // Store the result in the C array
            C[i * n + j] = Cij;
        }
    }
}

void mmul4(const std::vector<double>& A, const std::vector<double>& B, double* C, const unsigned int n) {
    // Loop through the rows of C
    for (unsigned int i = 0; i < n; ++i) {
        // Loop through the columns of C
        for (unsigned int j = 0; j < n; ++j) {
            // Initialize the result for Cij to 0
            double Cij = 0.0;
            
            // Perform the dot product of the ith row of A with the jth column of B
            for (unsigned int k = 0; k < n; ++k) {
                Cij += A[i * n + k] * B[k * n + j];
            }
            
            // Store the result in the C array
            C[i * n + j] = Cij;
        }
    }
}
