all: pure mpi openmp hybrid

pure:
    g++ main1.cpp md5_unroll1.cpp util1.cpp -Wall -O3 -std=c++17 -o md5craker1 -fopenmp
mpi:
    mpicxx -fopenmp mainMPI1.cpp md5_unroll1.cpp util1.cpp -o md5craker_mpi1 -O3
openmp:
    g++ mainOpenMP1.cpp md5_unroll1.cpp util1.cpp -fopenmp -o md5craker_omp1 -O3
hybrid:
    mpicxx -fopenmp mainHybrid1.cpp md5_unroll1.cpp util1.cpp  -o md5craker_hybrid1 -O3
clean:
    rm md5craker1 md5craker_omp1 md5craker_mpi1 md5craker_hybrid1 *.out *.err

#Fixed for errors by Mahmudul Hassan
