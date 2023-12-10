#include <iostream>
#include <string>
#include <fstream>
#include <vector>
#include <chrono>
#include "omp.h"

// custom library
#include "md51.h"
#include "util1.h"

using namespace std;
using chrono::high_resolution_clock;
using chrono::duration;

const int CONST_CHARSET_LENGTH = 62; // Assuming 26 letters (case-insensitive) + 10 digits

vector<char> generateAlphabet() {
    vector<char> alphabet;
    for (char c = 'A'; c <= 'Z'; c++) alphabet.push_back(c);
    for (char c = 'a'; c <= 'z'; c++) alphabet.push_back(c);
    for (int i = 0; i <= 9; i++) alphabet.push_back('0' + i);
    return alphabet;
}

void md5_crack(string hash, string filename);

int main(int argc, char* argv[]) {
    if (argc == 3 || argc == 4) {
        string type = argv[1];
        string hash = argv[2];
        string dict = (argc == 4) ? argv[3] : "";

        transform(type.begin(), type.end(), type.begin(), ::toupper);

        if (type == "MD5") {
            cout << "Hashing algorithm: MD5" << endl;
            cout << "HashCode: " << hash << endl;
            if (!dict.empty()) cout << "Filename: " << dict << endl;

            md5_crack(hash, dict);
        }

    } else {
        showHelper();
    }
}

void md5_crack(string hash, string filename) {
    int tries = 0;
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
        vector<char> alphabet = generateAlphabet();
        cout << "Generating data from \"";

        for (char ch : alphabet) {
            cout << ch;
        }

        cout << "\" ..." << endl;

        volatile bool find = false;
        long long maxVal = static_cast<long long>(pow(CONST_CHARSET_LENGTH, PASSWORD_LEN));
        cout << "Total combinations: " << maxVal << endl;

        long long totalCount = 0;
        double duration_sec = 0;

        high_resolution_clock::time_point start = high_resolution_clock::now();
        high_resolution_clock::time_point end;

        #pragma omp parallel for shared(find) schedule(dynamic) reduction(+:totalCount) num_threads(12)
        for (long long i = 0; i < maxVal; i++) {
            if (find) {
                continue;
            }
            totalCount += 1;
            string cand = customToString(i);
            string hash_sum = md5(cand);

            if (hash_sum == hash) {
                cout << "*** Thread" << omp_get_thread_num() << "[" << i << "] - PASSWORD FOUND - " << cand << " ***" << endl;
                cout.flush();
                find = true;
                end = high_resolution_clock::now();
                duration_sec = std::chrono::duration_cast<duration<double>>(end - start).count();
            }
        }

        cout << "Duration = " << duration_sec << " sec" << endl;
        cout << "Throughput = " << totalCount / duration_sec << " #hash/sec" << endl;
    }
}
