#include "all_your_base.h"
#include <math.h>
#include <iostream>
#include <algorithm>

namespace all_your_base {
    vector<uint> convert(uint in_base, vector<uint> in_digits, uint out_base) {
        if (in_base < 2 || out_base < 2)
            throw std::invalid_argument("Invalid base: Base must be at least 2.");
        
        vector<uint> out_digits;
        uint num = 0;

        for (uint i=0; i<in_digits.size(); i++) {
            if (in_digits[i] >= in_base)
                throw std::invalid_argument("Invalid base: Base must be at least 2.");
            
            num += in_digits[i] * pow(in_base, in_digits.size() - i - 1);
        }

        while (num) {
            out_digits.push_back(num % out_base);
            num /= out_base;
        }

        std::reverse(out_digits.begin(), out_digits.end());
        
        return out_digits;
    }
}
