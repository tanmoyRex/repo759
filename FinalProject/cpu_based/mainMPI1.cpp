#include <algorithm>
#include <iostream>
#include <string>
#include <fstream>
#include <cmath>
#include <vector>
#include <chrono>
#include <mpi.h>
#include "omp.h"

// custom library
#include "md51.h"
#include "util1.h"

using namespace std;
using chrono::high_resolution_clock;
using chrono::duration;

const int CONST_CHARSET_LENGTH = 62; // Assuming 26 letters (case-insensitive) + 10 digits

vector<char> alphabet;
double startTime;
long long totalCount = 0;
int tag = 1;

void md5_crack(string hash, string file);

void run_MPI(int rank, int size, int maxVal, string hash);

int main(int argc, char* argv[]) {
    int rank;
    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (argc == 3 || argc == 4) {
        string type = argv[1];
        string hash = argv[2];
        string dict = (argc == 4) ? argv[3] : "";
        
        transform(type.begin(), type.end(), type.begin(), ::toupper);

        if (type == "MD5") {
            if (rank == 0) {
                cout << "Hashing algorithm: MD5" << endl;
                cout << "HashCode: " << hash << endl;
                if (!dict.empty()) cout << "Filename: " << dict << endl;
            }

            md5_crack(hash, dict);
        }

    } else {
        showHelper();
    }

    MPI_Finalize();
}

void run_MPI(int rank, int size, int maxVal, string hash) {
    long long localCount = 0;
    long long start = maxVal / size * rank;
    long long end = maxVal / size * (rank + 1);
    int find = 0;
    double duration_sec = 0;

    MPI_Barrier(MPI_COMM_WORLD);
    startTime = MPI_Wtime();

    for (long long i = start; i < end && !find; i++) {
        string cand = customToString(i);
        string hash_sum = md5(cand);
        localCount++;

        if (hash_sum == hash) {
            cout << "*** Rank" << rank << "[" << i << "] - PASSWORD FOUND - " << cand << " ***" << endl;
            duration_sec = MPI_Wtime() - startTime;
            find = 1;
            MPI_Bcast(&find, 1, MPI_INT, rank, MPI_COMM_WORLD);
        }
    }

    MPI_Allreduce(&localCount, &totalCount, 1, MPI_LONG_LONG_INT, MPI_SUM, MPI_COMM_WORLD);

    if (duration_sec && rank == 0) {
        cout << "Duration = " << duration_sec << " sec" << endl;
        cout << "Throughput = " << totalCount / duration_sec << " #hash/sec" << endl;
    }
}

void md5_crack(string hash, string filename) {
    int tries = 0;
    int size, rank;
    MPI_Comm_size(MPI_COMM_WORLD, &size);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (!filename.empty()) { // direct dictionary mapping
        cout << "Cracking..." << endl << endl;
        ifstream file(filename);
        string pass;

        while (file >> pass) {
            tries++;
            string hash_sum = md5(pass);

            if (hash_sum == hash) {
                cout << "[" << tries << "] - PASSWORD FOUND - " << pass << endl;
                return;
            } else if (tries % 1000000 == 0) {
                cout << "[" << tries << "] - FAILED ATTEMPT - " << pass << endl;
            }
        }
    } else { // brute force
        for (char c = 'A'; c <= 'Z'; c++) alphabet.push_back(c);
        for (char c = 'a'; c <= 'z'; c++) alphabet.push_back(c);
        for (int i = 0; i <= 9; i++) alphabet.push_back('0' + i);

        long long maxVal = static_cast<long long>(pow(CONST_CHARSET_LENGTH, PASSWORD_LEN));

        if (rank == 0) {
            cout << "MPI rank size: " << size << endl;
            cout << "Generating data from \"";

            for (char ch : alphabet) {
                cout << ch;
            }

            cout << "\" ..." << endl;
            cout << "Total combinations: " << maxVal << endl;
        }

        run_MPI(rank, size, maxVal, hash);
    }
}
