#include <algorithm>
#include <chrono>
#include <fstream>
#include <iostream>
#include <math.h>
#include <string>
#include <vector>

// Include custom libraries if any
#include "md51.h"
#include "util1.h"

using namespace std;
using namespace chrono;

// Define constants
const int CHARSET_LENGTH = 62; // Uppercase, lowercase, digits
const int PASSWORD_LEN = 8;     // Adjust this as needed

// Generate character set
vector<char> generate_charset() {
  vector<char> charset;
  for (char c = 'A'; c <= 'Z'; c++) charset.push_back(c);
  for (char c = 'a'; c <= 'z'; c++) charset.push_back(c);
  for (int i = 0; i <= 9; i++) charset.push_back('0' + i);
  return charset;
}

// Hash cracking function
void md5_crack(string hash, string filename) {
  // Initialize variables
  int tries = 0;
  long long max_val = pow(CHARSET_LENGTH, PASSWORD_LEN);
  high_resolution_clock::time_point start, end;
  duration<double, std::milli> duration;

  // Start timing
  start = high_resolution_clock::now();

  // Check if dictionary file is provided
  if (!filename.empty()) {
    // Dictionary cracking
    cout << "Cracking with dictionary..." << endl;
    ifstream file(filename);
    string pass;
    while (file >> pass) {
      tries++;
      string hash_sum = md5(pass);
      if (hash_sum == hash) {
        end = high_resolution_clock::now();
        duration = duration_cast<duration<double, std::milli>>(end - start);
        cout << "[Found] - " << pass << " (" << tries << " tries, " << duration.count() / 1000 << "s)" << endl;
        return;
      }
    }
    cout << "Password not found in dictionary." << endl;
  } else {
    // Brute-force cracking
    cout << "Generating data..." << endl;
    cout << "Total combinations: " << max_val << endl;
    vector<char> charset = generate_charset();

    long long total_count = 0;
    for (long long i = 0; i < max_val; i++) {
      total_count++;
      string candidate = customToString(i, charset);
      string hash_sum = md5(candidate);
      if (hash_sum == hash) {
        end = high_resolution_clock::now();
        duration = duration_cast<duration<double, std::milli>>(end - start);
        cout << "*** Password found - " << candidate << " ***" << endl;
        cout << "Duration: " << duration.count() / 1000 << " sec" << endl;
        cout << "Throughput: " << total_count / duration.count() * 1000 << " #hash/sec" << endl;
        return;
      }
    }
    cout << "Password not found after trying all combinations." << endl;
  }
}

int main(int argc, char* argv[]) {
  if (argc != 3 && argc != 4) {
    show_helper();
    return 1;
  }

  string algorithm(argv[1]);
  transform(algorithm.begin(), algorithm.end(), algorithm.begin(), ::toupper);

  if (algorithm != "MD5") {
    cout << "Unsupported algorithm: " << algorithm << endl;
    return 1;
  }

  string hash(argv[2]);
  string filename = argc == 4 ? argv[3] : "";

  md5_crack(hash, filename);

  return 0;
}
