#pragma once

#include <iostream>
#include <vector>
#include <string>

constexpr int PASSWORD_LEN = 5;
constexpr char CONST_CHARSET[] = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
constexpr size_t CONST_CHARSET_LENGTH = sizeof(CONST_CHARSET) - 1;

extern std::vector<char> alphabet;

void showHelper();
std::string customToString(long long val);
