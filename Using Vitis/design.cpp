#include <ap_int.h>

void mykernel(const ap_uint<128> data_in, ap_uint<4> &crc_out) {

    // Polynomial g(x) = 10110 (CRC-4)
    const ap_uint<4> poly = 0b0110;

    ap_uint<132> data = (data_in << 4);  // Append 4 zeros for CRC
    ap_uint<4> rem = 0;

    // Perform division
    CRC_LOOP: for (int i = 131; i >= 4; i--) {
        if (data[i] == 1) {
            rem ^= poly;  // XOR with polynomial
        }
        rem <<= 1;
        rem[0] = data[i - 1];
    }

    crc_out = rem;  // Final 4-bit CRC
}
