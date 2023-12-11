#pragma once

#include <iostream>
#include <array>

constexpr int PASSWORD_LEN = 5;
constexpr char CONST_CHARSET[] = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
constexpr int CONST_CHARSET_LENGTH = sizeof(CONST_CHARSET) - 1;

// variable
constexpr std::array<char, CONST_CHARSET_LENGTH> alphabet = CONST_CHARSET;

// function
void showHelper();
std::string customToString(const long long val);
