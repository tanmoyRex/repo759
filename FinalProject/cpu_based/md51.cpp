#include <array>
#include <cstdint>
#include <cstring>
#include <sstream>
#include <iomanip>

class MD5 {
public:
    MD5(const std::string& text);

    std::string hex2String() const;

private:
    void processBlock(const unsigned char block[64]);
    void pipeline(const unsigned char input[], int length);
    void padding(const unsigned char input[], int len);
    void encode(unsigned char output[], const std::array<uint32_t, 4>& input, int len);

    static constexpr std::array<uint32_t, 64> md5Constants = {
        0xd76aa478,0xe8c7b756,0x242070db, /* ... rest of the constants ... */
    };

    static constexpr std::array<uint32_t, 16> md5ShiftAmounts = {
        7, 12, 17, 22, 5, 9, 14, 20, 4, 11, 16, 23, 6, 10, 15, 21
    };

    uint32_t state[4];
    unsigned char buffer[64];
    uint64_t count[2];
    unsigned char digest[16];
    bool done;
};

MD5::MD5(const std::string& text) : done(false) {
    std::memset(buffer, 0, sizeof(buffer));
    std::memset(count, 0, sizeof(count));

    state[0] = 0x67452301;
    state[1] = 0xefcdab89;
    state[2] = 0x98badcfe;
    state[3] = 0x10325476;

    pipeline(reinterpret_cast<const unsigned char*>(text.c_str()), text.length());

    static constexpr unsigned char padding[64] = { 0x80, 0 };
    int padLen = (count[0] / 8 % 64 < 56) ? (56 - count[0] / 8 % 64) : (120 - count[0] / 8 % 64);
    pipeline(padding, padLen);
    pipeline(reinterpret_cast<const unsigned char*>(count), 8);

    encode(digest, std::array<uint32_t, 4>{state[0], state[1], state[2], state[3]}, 16);
    done = true;
}

void MD5::padding(const unsigned char input[], int len) {
    std::array<uint32_t, 16> output;
    for (int i = 0, j = 0; j < len; i++, j += 4)
        output[i] = (static_cast<uint32_t>(input[j])) | (static_cast<uint32_t>(input[j + 1]) << 8) |
                    (static_cast<uint32_t>(input[j + 2]) << 16) | (static_cast<uint32_t>(input[j + 3]) << 24);
    processBlock(reinterpret_cast<const unsigned char*>(output.data()));
}

void MD5::encode(unsigned char output[], const std::array<uint32_t, 4>& input, int len) {
    for (int i = 0, j = 0; j < len; i++, j += 4) {
        output[j]     = input[i] & 0xff;
        output[j + 1] = (input[i] >> 8) & 0xff;
        output[j + 2] = (input[i] >> 16) & 0xff;
        output[j + 3] = (input[i] >> 24) & 0xff;
    }
}

std::string MD5::hex2String() const {
    if (!done)
        return "";

    std::stringstream stream;
    stream << std::hex << std::setfill('0');
    for (int i = 0; i < 16; i++) {
        stream << std::setw(2) << static_cast<unsigned>(digest[i]);
    }
    return stream.str();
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
            case 0: tmp = FF(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]); break;
            case 1: bufferIdx = (i * 5 + 1) % 16; tmp = GG(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]); break;
            case 2: bufferIdx = (i * 3 + 5) % 16; tmp = HH(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]); break;
            case 3: bufferIdx = (i * 7) % 16; tmp = II(a, b, c, d, x[bufferIdx], md5ShiftAmounts[shiftIdx], md5Constants[i]); break;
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
    if (count[0] < (length << 3))
        count[1]++;

    count[1] += (length >> 29);
    int front = 64 - idx;

    if (length >= front) {
        std::memcpy(&buffer[idx], input, front);
        processBlock(buffer);

        for (i = front; i + 64 <= length; i += 64)
            processBlock(&input[i]);

        idx = 0;
    }

    std::memcpy(&buffer[idx], &input[i], length - i);
}

inline uint32_t F(uint32_t x, uint32_t y, uint32_t z) { return z ^ (x & (y ^ z)); }
inline uint32_t G(uint32_t x, uint32_t y, uint32_t z) { return y ^ (z & (x ^ y)); }
inline uint32_t H(uint32_t x, uint32_t y, uint32_t z) { return x ^ y ^ z; }
inline uint32_t I(uint32_t x, uint32_t y, uint32_t z) { return y ^ (x | ~z); }

inline uint32_t rotate_left(uint32_t x, int n) {
    return (x << n) | (x >> (32 - n));
}

inline uint32_t FF(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
    return b + rotate_left(a + F(b, c, d) + x + ac, shift);
}

inline uint32_t GG(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
    return b + rotate_left(a + G(b, c, d) + x + ac, shift);
}

inline uint32_t HH(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
    return b + rotate_left(a + H(b, c, d) + x + ac, shift);
}

inline uint32_t II(uint32_t a, uint32_t b, uint32_t c, uint32_t d, uint32_t x, uint32_t shift, uint32_t ac) {
    return b + rotate_left(a + I(b, c, d) + x + ac, shift);
}

std::string md5(const std::string str) {
    MD5 md5 = MD5(str);
    return md5.hex2String();
}
