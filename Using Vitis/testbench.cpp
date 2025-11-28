#include <iostream>
#include "ap_int.h"

void mykernel(const ap_uint<128> data_in, ap_uint<4> &crc_out);

int main() {

    ap_uint<128> data = 0b11010011101100;   // Example data
    ap_uint<4> crc;

    mykernel(data, crc);

    std::cout << "CRC = " << crc << std::endl;

    return 0;
}
