#include "util.h"
#include <iostream>
#include <string>

void showHelper() {
    std::cout << "Usage: ./md5cracker1 [HASH-TYPE] [HASH] [DICTIONARY] [-v]" << std::endl;
}

std::string customToString(long long val) {
    std::string ret;
    static const size_t size = alphabet.size();
    while (val) {
        ret += alphabet[val % size];
        val /= size;
    }
    return ret;
}
