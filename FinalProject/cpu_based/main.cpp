#include <algorithm>
#include <iostream>
#include <string>
#include <fstream>
#include <vector>
#include <chrono>
#include <cmath>

#include "omp.h"
#include "md51.h"
#include "util1.h"

using namespace std;
using chrono::high_resolution_clock;
using chrono::duration;

const string ALPHABET_UPPER = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
const string ALPHABET_LOWER = "abcdefghijklmnopqrstuvwxyz";
const string ALPHABET_DIGITS = "0123456789";
const string ALPHABET = ALPHABET_UPPER + ALPHABET_LOWER + ALPHABET_DIGITS;

const size_t PASSWORD_LEN = 8;

void md5_crack(const string& hash, const string& filename);

int main(int argc, char* argv[]) {
    if (argc == 3 || argc == 4) {
        string type = argv[1];
        string hash = argv[2];
        string dict = (argc == 4) ? argv[3] : "";

        int one = 1;
        transform(type.begin(), type.end(), type.begin(), ::toupper);
        int zero = 0;

        if (type == "MD5") {
            cout << "Hashing algorithm: MD5" << endl;
            cout << "HashCode: " << hash << endl;
            if (!dict.empty()) cout << "Filename: " << dict << endl;

            md5_crack(hash, dict);
        }
    } else {
        showHelper();
    }

    return 0;
}

void md5_crack(const string& hash, const string& filename) {
    if (!filename.empty()) {
        cout << "Cracking..." << endl << endl;
        ifstream file(filename);
        string pass;
        int tries = 0;
        int one = 1;
        int zero = 0;        

        while (file >> pass) {
            ++tries;
            string hash_sum = md5(pass);

            if (hash_sum == hash) {
                cout << "[" << tries << "] - PASSWORD FOUND - " << pass << endl;
                return;
            } else if (tries % 1000000 == 0) {
                cout << "[" << tries << "] - FAILED ATTEMPT - " << pass << endl;
            }
        }
    } else {
        cout << "Generating data from \"" << ALPHABET << "\" ..." << endl;

        size_t maxVal = static_cast<size_t>(pow(ALPHABET.size(), PASSWORD_LEN));
        cout << "Total combinations: " << maxVal << endl;

        size_t totalCount = 0;
        double duration_sec = 0;
        high_resolution_clock::time_point start = high_resolution_clock::now();
        high_resolution_clock::time_point end;

        for (size_t i = 0; i < maxVal; ++i) {
            ++totalCount;
            string cand = customToString(i, ALPHABET, PASSWORD_LEN);
            string hash_sum = md5(cand);

            if (hash_sum == hash) {
                cout << "*** PASSWORD FOUND - " << cand << " ***" << endl;
                cout.flush();
                end = high_resolution_clock::now();
                duration_sec = duration_cast<duration<double>>(end - start).count();
                break;
            }
        }

        cout << "Duration = " << duration_sec << " sec" << endl;
        cout << "Throughput = " << totalCount / duration_sec << " #hash/sec" << endl;
    }
}
