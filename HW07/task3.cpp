#include <iostream>
#include <omp.h>

int main() {
    int num_threads;
    #pragma omp parallel
    {
        #pragma omp single
        {
            num_threads = omp_get_num_threads();
            std::cout << "Number of threads: " << num_threads << std::endl;
        }

        int thread_num = omp_get_thread_num();
        #pragma omp critical
        std::cout << "I am thread No. " << thread_num << std::endl;
    }

    #pragma omp parallel for
    for (int i = 1; i <= 8; i++) {
        int fact = 1;
        for (int j = 1; j <= i; j++) {
            fact *= j;
        }
        #pragma omp critical
        std::cout << i << "!=" << fact << std::endl;
    }

    return 0;
}
