#include <stdio.h>
#include <time.h>
#include <stdlib.h>
#include <stdint.h>

#include <cuda_runtime.h>
#include <cuda_runtime_api.h>
#include <curand_kernel.h>

#define CHECK_ERROR(ans) { gpuAssert((ans), __FILE__, __LINE__); }
void gpuAssert(cudaError_t code, const char *file, int line, bool abort = true){
    if(code != cudaSuccess){
        std::cerr << "GPUassert: " << cudaGetErrorString(code) << " " << file << " " << line << std::endl;
        if(abort) exit(code);
    }
}

__device__ uint32_t F(uint32_t x, uint32_t y, uint32_t z) {
    return z ^ (x & (y ^ z));
}

__device__ uint32_t G(uint32_t x, uint32_t y, uint32_t z) {
    return y ^ (z & (x ^ y));
}

__device__ uint32_t H(uint32_t x, uint32_t y, uint32_t z) {
    return x ^ y ^ z;
}

__device__ uint32_t I(uint32_t x, uint32_t y, uint32_t z) {
    return y ^ (x | ~z);
}

__device__ uint32_t rotate_left(uint32_t x, int n) {
    return (x << n) | (x >> (32-n));
}

__device__ void padding(uint32_t* x, unsigned char data[], uint32_t length) {
    // padding the input string
    int i = 0;
    for(i=0; i < length; i++){
        x[i / 4] |= data[i] << ((i % 4) * 8);
    }
    
    x[i / 4] |= 0x80 << ((i % 4) * 8);

    uint32_t bitlen = length * 8;
    x[14] = bitlen;
    x[15] = 0;
}

__device__ void md5Hash(unsigned char* data, uint32_t length, uint32_t *res) {
    // Constants
    const uint32_t a0 = 0x67452301;
    const uint32_t b0 = 0xEFCDAB89;
    const uint32_t c0 = 0x98BADCFE;
    const uint32_t d0 = 0x10325476;
  
    uint32_t a = 0;
    uint32_t b = 0;
    uint32_t c = 0;
    uint32_t d = 0;
    
    // padding the input string
    uint32_t x[16] = {0,0,0,0,0,0,0,0,0,0,0,0,0,0};
    padding(x, data, length);
 
    a = a0;
    b = b0;
    c = c0;
    d = d0;
 
    for (int i = 0; i < 64; i++) {
        int round = i >> 4;
        int bufferIdx = i;
        int shiftIdx = (round << 2) | (i & 3);
        uint32_t tmp = 0;
        switch (round)
        {
        case 0: // 0 - 15 F
            bufferIdx = i;
            tmp = F(b, c, d);
            break;
        case 1: // 16 - 31 G
            bufferIdx = (i*5 + 1) % 16;
            tmp = G(b, c, d);
            break;
        case 2: // 32 - 47 H
            bufferIdx = (i*3 + 5) % 16;
            tmp = H(b, c, d);
            break;
        case 3: // 48 - 63 I
            bufferIdx = (i*7) % 16;
            tmp = I(b, c, d);
            break;
        }
        tmp = tmp + a + md5_constants[i] + x[bufferIdx];
        a = d;
        d = c;
        c = b;
        b = b + rotate_left(tmp, md5_shift_amounts[shiftIdx]);
    }
    a += a0;
    b += b0;
    c += c0;
    d += d0;
 
    res[0] = a;
    res[1] = b;
    res[2] = c;
    res[3] = d;
}