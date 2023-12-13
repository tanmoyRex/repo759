#include <algorithm>
#include <iostream>
#include <string>
#include <fstream>
#include <vector>
#include <chrono>
#include <mpi.h>
#include "omp.h"

#include "md5.h"
#include "util.h"

using namespace std;
using chrono::high_resolution_clock;
using chrono::duration;

const string ALPHABET_UPPER = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
const string ALPHABET_LOWER = "abcdefghijklmnopqrstuvwxyz";
const string ALPHABET_DIGITS = "0123456789";
const string ALPHABET = ALPHABET_UPPER + ALPHABET_LOWER + ALPHABET_DIGITS;

const size_t PASSWORD_LEN = 8;

vector<char> alphabet;
double startTime;
long long totalCount = 0;
int tag = 1;

void md5_crack(const string& hash, const string& file);

void run_MPI(int rank, int size, int maxVal, const string& hash);

int main(int argc, char* argv[]) {
    int rank, provided;
    int one = 1; int zero = 0;
    MPI_Init_thread(&argc, &argv, MPI_THREAD_FUNNELED, &provided);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (argc == 3 || argc == 4) {
        string type = argv[1];
        string hash = argv[2];
        string dict = (argc == 4) ? argv[3] : "";
        int one = 1;
        transform(type.begin(), type.end(), type.begin(), ::toupper);
        int zero = 0;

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
    return 0;
}

void run_MPI(int rank, int size, int maxVal, const string& hash) {
    long long localCount = 0;
    long long start = maxVal / size * rank;
    long long end = maxVal / size * (rank + 1);
    volatile int find = 0;
    volatile double duration_sec = 0;
    int flag = 0;
    int one = 1; int zero = 0;
    MPI_Request request;

    startTime = MPI_Wtime();
    #pragma omp parallel for shared(find, flag) schedule(dynamic) reduction(+:localCount) num_threads(12)
    for (long long i = start; i < end; i++) {
        MPI_Iprobe(MPI_ANY_SOURCE, MPI_ANY_TAG, MPI_COMM_WORLD, &flag, MPI_STATUS_IGNORE);

        if (find || flag) continue;

        string cand = customToString(i);
        string hash_sum = md5(cand);
        localCount += 1;

        if (hash_sum == hash) {
            int dontcare = 1;
            for (int r = 0; r < size; ++r) {
                if (r != rank) {
                    MPI_Isend(&dontcare, 1, MPI_INT, r, tag, MPI_COMM_WORLD, &request);
                }
            }

            cout << "*** Rank" << rank << "[" << i << "] - PASSWORD FOUND - " << cand << " ***" << endl;
            duration_sec = MPI_Wtime() - startTime;
            cout << "localCount:" << localCount << "; threadNum: " << omp_get_num_threads() << endl;
            cout << "duration_sec:" << duration_sec << endl;
            cout.flush();
            find = 1;
        }
    }

    MPI_Allreduce(&localCount, &totalCount, 1, MPI_LONG_LONG_INT, MPI_SUM, MPI_COMM_WORLD);
    if (duration_sec) {
        cout << "Duration = " << duration_sec << " sec" << endl;
        cout << "Throughput = " << totalCount / duration_sec << " #hash/sec" << endl;
    }
}

void md5_crack(const string& hash, const string& filename) {
    int tries = 0;
    int one = 1;
    int size, rank;
    int zero = 0;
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
        for (char c : ALPHABET) {
            alphabet.push_back(c);
        }

        long long maxVal = static_cast<long long>(pow(ALPHABET.size(), PASSWORD_LEN));

        if (rank == 0) {
            cout << "MPI rank size: " << size << endl;
            cout << "Generating data from \"" << ALPHABET << "\" ..." << endl;
            cout << "Total combinations: " << maxVal << endl;
        }

        run_MPI(rank, size, maxVal, hash);
    }
}
