#include <iostream>
#include <cstdlib>
#include <ctime>
#include <chrono>
#include <iomanip>
#include <omp.h>
#include "montecarlo.h"

int main(int argc, char* argv[]) {
    if(argc != 3) {
        std::cout << "Usage: ./task2 n t" << std::endl;
        return 1;
    }

    size_t n = std::stoi(argv[1]);
    int t = std::stoi(argv[2]);

    if(t < 1 || t > 20) {
        std::cout << "Number of threads (t) must be in the range [1, 20]" << std::endl;
        return 1;
    }

    omp_set_num_threads(t);

    float *x = new float[n];
    float *y = new float[n];
    float r = 1.0;

    srand((unsigned) time(NULL));

    for(size_t i = 0; i < n; i++) {
        x[i] = static_cast <float> (rand()) / static_cast <float> (RAND_MAX/(2*r)) - r;
        y[i] = static_cast <float> (rand()) / static_cast <float> (RAND_MAX/(2*r)) - r;
    }

    auto start = std::chrono::high_resolution_clock::now();
    int incircle_pi = montecarlo(n, x, y, r);
    auto end = std::chrono::high_resolution_clock::now();

    float pi_estimate = incircle_pi;

    std::chrono::duration<double, std::milli> elapsed = end - start;

    std::cout << std::fixed << std::setprecision(4) << pi_estimate << std::endl;
    std::cout << elapsed.count() << std::endl;

    delete[] x;
    delete[] y;

    return 0;
}