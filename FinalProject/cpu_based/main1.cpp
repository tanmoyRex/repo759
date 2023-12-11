#include <algorithm>
#include <chrono>
#include <fstream>
#include <iostream>
#include <math.h>
#include <string>
#include <vector>
#include <cmath>
#include <openssl/md5.h>

// Include custom libraries if any
#include "md51.h"
#include "util1.h"


constexpr int PASSWORD_LEN = 8;

using namespace std;
using namespace std::chrono;

// Function declarations
string md5(const string& str);
void md5_crack(const string& hash, const string& charset);

int main(int argc, char* argv[]) {
    if (argc != 3) {
        cerr << "Usage: " << argv[0] << " [HASH] [CHARSET]" << endl;
        return 1;
    }

    showHelper();
    string hash = argv[1];
    string charset = argv[2];

    md5_crack(hash, charset);

    return 0;
}

// Function definitions

void md5_crack(const string& hash, const string& charset) {
    high_resolution_clock::time_point start, end;
    duration<double, milli> duration;

    start = high_resolution_clock::now();
    for (long long i = 0; i < static_cast<long long>(pow(charset.size(), PASSWORD_LEN)); ++i) {
        string candidate = customToString(i, charset);
        if (md5(candidate) == hash) {
            cout << "Password found: " << candidate << endl;
            break;
        }
    }
    end = high_resolution_clock::now();

    duration = duration_cast<duration<double>>(end - start);
    cout << "Time taken: " << duration.count() << " seconds" << endl;
}

// You can replace the following md5 function with your actual implementation


string md5(const string& str) {
  unsigned char digest[MD5_DIGEST_LENGTH];
  MD5((unsigned char*)str.c_str(), str.size(), (unsigned char*)&digest);    

  char mdString[33];
  for(int i = 0; i < 16; i++)
     sprintf(&mdString[i*2], "%02x", (unsigned int)digest[i]);

  return string(mdString);
}
