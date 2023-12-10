#include "util1.h"
#include <string>
#include <sstream>

void showHelper() {
    std::cout << "Usage: ./md5craker [HASH-TYPE] [HASH] [DICTIONARY] [-v]" << std::endl;
}

std::string customToString(const long long val) { 
    std::ostringstream oss;
    static const size_t size = alphabet.size();
    long long value = val;
    while (value) { 
        oss << alphabet[value % size];
        value /= size;
    }
    return oss.str();
}