Here is a more optimized version of the "md5.cpp" code:

```cpp
#include "md5.h"
#include <cstring>

namespace {
    constexpr uint32_t F(uint32_t x, uint32_t y, uint32_t z) {
        return z ^ (x & (y ^ z));
    }

    constexpr uint32_t G(uint32_t x, uint32_t y, uint32_t z) {
        return y ^ (z & (x ^ y));
    }

    constexpr uint32_t H(uint32_t x, uint32_t y, uint32_t z) {
        return x ^ y ^ z;
    }

    constexpr uint32_t I(uint32_t x, uint32_t y, uint32_t z) {
        return y ^ (x | ~z);
    }

    constexpr uint32_t rotate_left(uint32_t x, int n) {
        return (x << n) | (x >> (32 - n));
    }

    constexpr uint32_t FF(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
        return b + rotate_left(a + F(b, c, d) + x + ac, shift);
    }

    constexpr uint32_t GG(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
        return b + rotate_left(a + G(b, c, d) + x + ac, shift);
    }

    constexpr uint32_t HH(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
        return b + rotate_left(a + H(b, c, d) + x + ac, shift);
    }

    constexpr uint32_t II(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
        return b + rotate_left(a + I(b, c, d) + x + ac, shift);
    }
}

MD5::MD5(const std::string &text) : done(false) {
    count[0] = count[1] = 0;
    state[0] = 0x67452301;
    state[1] = 0xefcdab89;
    state[2] = 0x98badcfe;
    state[3] = 0x10325476;
    pipeline(text.c_str(), text.length());
    static const unsigned char padding[64] = {0x80, 0};
    if (!done) {
        int padLen = ((count[0] >> 3) < 56) ? (56 - (count[0] >> 3)) : (120 - (count[0] >> 3));
        pipeline(padding, padLen);
        pipeline(reinterpret_cast<const unsigned char*>(&count), 8);
        encode(digest, state, 16);
        done = true;
    }
}

void MD5::padding(unsigned int output[], const unsigned char input[], int len) {
    for (int i = 0, j = 0; j < len; i++, j += 4)
        output[i] = (input[j]) | (input[j + 1] << 8) | (input[j + 2] << 16) | (input[j + 3] << 24);
}

void MD5::encode(unsigned char output[], const unsigned int input[], int len) {
    for (int i = 0, j = 0; j < len; i++, j += 4) {
        output[j] = input[i] & 0xff;
        output[j + 1] = (input[i] >> 8) & 0xff;
        output[j + 2] = (input[i] >> 16) & 0xff;
        output[j + 3] = (input[i] >> 24) & 0xff;
    }
}

void MD5::processBlock(const unsigned char block[64]) {
    uint32_t a = state[0], b = state[1], c = state[2], d = state[3], x[16];
    padding(x, block, 64);

    for (int i = 0; i < 64; i++) {
        int round = i >> 4;
        int bufferIdx = i;
        int shiftIdx = (round << 2) | (i & 3);
        uint32_t tmp = 0;
        switch (round) {
            case 0: // 0 - 15 FF
                tmp = FF(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]);
                break;
            case 1: // 16 - 31 GG
                bufferIdx = (i * 5 + 1) % 16;
                tmp = GG(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]);
                break;
            case 2: // 32 - 47 HH
                bufferIdx = (i * 3 + 5) % 16;
                tmp = HH(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]);
                break;
            case 3: // 48 - 63 II
                bufferIdx = (i * 7) % 16;
                tmp = II(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]);
                break;
        }
        a = d;
        d = c;
        c = b;
        b = tmp;
    }

    state[0] += a;
    state[1] += b;
    state[2] += c;
    state[3] += d;
}

void MD5::pipeline(const unsigned char input[], int length) {
    int i = 0;
    int idx = (count[0] >> 3) % 64;

    count[0] += (length << 3);
    count[1] += (length >> 29);

    int front = 64 - idx;

    if (length >= front) {
        memcpy(&buffer[idx], input, front);
        processBlock(buffer);

        for (i = front; i + 64 <= length; i += 64)
            processBlock(&input[i]);

        idx = 0;
    }

    memcpy(&buffer[idx], &input[i], length - i);
}

std::string MD5::hex2String() const {
    if (!done)
        return "";

    char buf[33];
    for (int i = 0; i < 16; i++)
        sprintf(buf + i * 2, "%02x", digest[i]);

    return std::string(buf);
}

std::string md5(const std::string str) {
    MD5 md5 = MD5(str);
    return md5.hex2String();
}
```