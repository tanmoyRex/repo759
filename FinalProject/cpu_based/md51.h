#pragma once

#include <cstring>
#include <iostream>
#include <array>
#include <vector>

class MD5 {
public:
  MD5(const std::string& text);
  void pipeline(const unsigned char* buf, int length) noexcept;
  void pipeline(const char* buf, int length) noexcept;
  std::string hex2String() const noexcept;

private:
  void processBlock(const std::array<unsigned char, 64>& block);
  static void padding(std::vector<unsigned int>& output, const std::vector<unsigned char>& input, int len);
  static void encode(std::vector<unsigned char>& output, const std::vector<unsigned int>& input); // Removed the 'len' parameter

  bool done;
  std::array<unsigned int, 2> count;   // 64bit counter for the number of bits (lo, hi)
  std::array<unsigned int, 4> state;   // digest so far
  std::array<unsigned char, 16> digest; // the result
  std::array<unsigned char, 64> buffer; // bytes that didn't fit in the last 64-byte chunk
};

// helper function
std::string md5(const std::string str);
