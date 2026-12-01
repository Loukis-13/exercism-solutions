#include "dnd_character.h"
#include <time.h>
#include <stdlib.h>

#define D6 (rand() % 6 + 1)
#define MIN(a, b) (a < b ? a : b)

int ability(void) {
    srand(time(NULL));

    int r1 = D6,
        r2 = D6,
        r3 = D6,
        r4 = D6,
        min = MIN(MIN(MIN(r1, r2), r3), r4);
    
    return r1 + r2 + r3 + r4 - min;
}

int modifier(int score) {
    return ((score & ~1) - 10) / 2;
}

dnd_character_t make_dnd_character(void) {
    int constitution = ability();
    
    return (dnd_character_t){
       .strength = ability(),
       .dexterity = ability(),
       .constitution = constitution,
       .intelligence = ability(),
       .wisdom = ability(),
       .charisma = ability(),
       .hitpoints = 10 + modifier(constitution)
    };
}
