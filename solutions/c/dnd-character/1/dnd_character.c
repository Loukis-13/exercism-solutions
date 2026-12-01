#include "dnd_character.h"
#include <time.h>
#include <stdlib.h>

#define D6 (rand() % 6 + 1)


int ability(void) {
    srand(time(NULL));
    return D6 + D6 + D6;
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
