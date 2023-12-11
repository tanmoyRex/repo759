#include <algorithm>
#include <chrono>
#include <fstream>
#include <iostream>
#include <mpi.h>
#include <omp.h>
#include <string>
#include <vector>

// Custom libraries
#include "md51.h"
#include "util1.h"

using namespace std;
using namespace chrono;

// Constants
const int CHARSET_LENGTH = 62; // Uppercase + lowercase + digits
const int PASSWORD_LEN = 8;    // Adjust as needed

// Generate character set
vector<char> generate_charset() {
  vector<char> charset;
  for (char c = 'A'; c <= 'Z'; c++) charset.push_back(c);
  for (char c = 'a'; c <= 'z'; c++) charset.push_back(c);
  for (int i = 0; i <= 9; i++) charset.push_back('0' + i);
  return charset;
}

// MPI cracking function
void md5_crack_mpi(string hash, string filename) {
  int rank, size;
  MPI_Comm_size(MPI_COMM_WORLD, &size);
  MPI_Comm_rank(MPI_COMM_WORLD, &rank);

  // Initialize variables
  long long tries = 0;
  long long max_val = pow(CHARSET_LENGTH, PASSWORD_LEN);
  volatile bool found = false;
  double start_time = MPI_Wtime();
  long long local_count = 0;

  // Check if dictionary file is provided
  if (!filename.empty()) {
    if (rank == 0) {
      cout << "Dictionary cracking..." << endl;
    }
    ifstream file(filename);
    string pass;
    while (file >> pass) {
      tries++;
      string hash_sum = md5(pass);
      if (hash_sum == hash) {
        found = true;
        break;
      }
    }
    file.close();
  } else {
    // Generate character set
    vector<char> charset = generate_charset();

    // Calculate workload for each rank
    long long start = max_val / size * rank;
    long long end = max_val / size * (rank + 1);

    if (rank == 0) {
      cout << "MPI rank size: " << size << endl;
      cout << "Total combinations: " << max_val << endl;
    }

    // Parallel brute-force cracking within each rank
    #pragma omp parallel for shared(found) schedule(dynamic) reduction(+:local_count) num_threads(12)
    for (long long i = start; i < end && !found; i++) {
      string candidate = customToString(i, charset);
      string hash_sum = md5(candidate);
      local_count++;
      if (hash_sum == hash) {
        found = true;
      }
    }
  }

  // Broadcast found flag and calculate total tries
  MPI_Allreduce(MPI_IN_PLACE, &found, 1, MPI_C_BOOL, MPI_LOR, MPI_COMM_WORLD);
  long long total_count;
  MPI_Allreduce(&local_count, &total_count, 1, MPI_LONG_LONG_INT, MPI_SUM, MPI_COMM_WORLD);

  // Print results
  if (found) {
    if (rank == 0) {
      cout << "*** Password found! ***" << endl;
      double duration = MPI_Wtime() - start_time;
      cout << "Duration: " << duration << " sec" << endl;
      cout << "Throughput: " << total_count / duration << " #hash/sec" << endl;
    }
  } else {
    if (rank == 0) {
      cout << "Password not found after trying all combinations." << endl;
    }
  }

  // Finalize MPI
  MPI_Finalize();
}

int main(int argc, char* argv[]) {
  if (argc != 3 && argc != 4) {
    show_helper();
    return 1;
  }

  string algorithm(argv[1]);
  transform(algorithm.begin(), algorithm.end(), algorithm.begin(), ::toupper);

  if (algorithm != "MD5") {
    cout << "\nUnsupported algorithm: " << algorithm << endl;
    return 1;
  }

string hash(argv[2]);
string filename = argc == 4 ? argv[3] : "";

MPI_Init_thread(&argc, &argv, MPI_THREAD_FUNNELED, nullptr);
md5_crack_mpi(hash, filename);

return 0;
}