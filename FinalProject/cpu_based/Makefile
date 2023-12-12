CXX = g++
MPICXX = mpicxx
CXXFLAGS = -Wall -O3 -std=c++17 -fopenmp
LDFLAGS = -fopenmp
TARGETS = md5craker1 md5craker_mpi1 md5craker_omp1 md5craker_hybrid1

all: $(TARGETS)

md5craker1: main.cpp md5_unroll.cpp util1.cpp
	$(CXX) $^ $(CXXFLAGS) -o $@

md5craker_mpi1: mainMPI.cpp md5_unroll.cpp util1.cpp
	$(MPICXX) $^ $(LDFLAGS) -o $@

md5craker_omp1: mainOpenMP.cpp md5_unroll.cpp util1.cpp
	$(CXX) $^ $(LDFLAGS) -o $@

md5craker_hybrid1: mainHybrid.cpp md5_unroll.cpp util1.cpp
	$(MPICXX) $^ $(LDFLAGS) -o $@

clean:
	rm -f $(TARGETS) *.out *.err
