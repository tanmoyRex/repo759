CXX = g++
MPICXX = mpicxx
CXXFLAGS = -Wall -O3 -fopenmp

all: pure mpi openmp hybrid

pure: md5craker1
mpi: md5craker_mpi1
openmp: md5craker_omp1
hybrid: md5craker_hybrid1

md5craker1: main1.cpp md5_unroll1.cpp util1.cpp
	$(CXX) $^ -o $@ $(CXXFLAGS)

md5craker_mpi1: mainMPI1.cpp md5_unroll1.cpp util1.cpp
	$(MPICXX) $^ -o $@ -O3

md5craker_omp1: mainOpenMP1.cpp md5_unroll1.cpp util1.cpp
	$(CXX) $^ -o $@ -fopenmp -O3

md5craker_hybrid1: mainHybrid1.cpp md5_unroll1.cpp util1.cpp
	$(MPICXX) $^ -o $@ -fopenmp -O3

clean:
	rm -f md5craker1 md5craker_omp1 md5craker_mpi1 md5craker_hybrid1 *.out *.err
