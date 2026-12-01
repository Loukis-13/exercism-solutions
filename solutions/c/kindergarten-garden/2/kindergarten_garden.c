#include "kindergarten_garden.h"

plant_t diagram_decode(char letter) {
    switch (letter) {
        case 'G':
            return GRASS;
        case 'C':
            return CLOVER;
        case 'R':
            return RADISHES;
        case 'V':
            return VIOLETS;
        default:
            return 0;
    }
}

plants_t plants(const char* diagram, const char* student) {
    int index = (*student - 'A') * 2;
    const char* second_line = diagram;

    while (*(second_line++) != '\n');

    return (plants_t){
        .plants = {
            diagram_decode(diagram[index]),
            diagram_decode(diagram[index + 1]),
            diagram_decode(second_line[index]),
            diagram_decode(second_line[index + 1])
        }
    };
}
