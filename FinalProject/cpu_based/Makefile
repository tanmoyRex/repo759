CXX = g++
MPICXX = mpicxx
CXXFLAGS = -Wall -O3 -std=c++17 -fopenmp
LDFLAGS = -fopenmp
TARGETS = md5craker md5craker_mpi md5craker_omp md5craker_hybrid

all: $(TARGETS)

md5craker: main1.cpp md5_unroll.cpp util1.cpp
	$(CXX) $^ $(CXXFLAGS) -o $@

md5craker_mpi: mainMPI.cpp md5_unroll.cpp util1.cpp
	$(MPICXX) $^ $(LDFLAGS) -o $@

md5craker_omp: mainOpenMP.cpp md5_unroll.cpp util1.cpp
	$(CXX) $^ $(LDFLAGS) -o $@

md5craker_hybrid: mainHybrid.cpp md5_unroll.cpp util1.cpp
	$(MPICXX) $^ $(LDFLAGS) -o $@

clean:
	rm -f $(TARGETS) *.out *.err
