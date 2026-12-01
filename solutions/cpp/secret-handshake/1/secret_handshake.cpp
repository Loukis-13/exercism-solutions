#include "secret_handshake.h"
#include <vector>
#include <string>
#include <algorithm>

namespace secret_handshake {
    std::vector<std::string> commands(int code) {
        std::vector<std::string> vec;

        if (0b0001 & code) vec.push_back("wink");
        if (0b0010 & code) vec.push_back("double blink");
        if (0b0100 & code) vec.push_back("close your eyes");
        if (0b1000 & code) vec.push_back("jump");
        if (0b10000 & code)
            std::reverse(vec.begin(), vec.end());
        
        return vec;
    }
}  // namespace secret_handshake
