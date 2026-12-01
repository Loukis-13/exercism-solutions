#include "grains.h"

uint64_t square(uint8_t index) {
    uint64_t pow = 1;
    while (--index) pow *= 2;
    return pow;
}

uint64_t total(void) {
    uint64_t sum = 0;
    for (uint64_t i = 0; i <= 64; i++) sum += square(i);
    return sum;
}
