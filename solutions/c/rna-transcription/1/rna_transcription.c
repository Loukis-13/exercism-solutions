#include <stdlib.h>
#include "rna_transcription.h"

char* to_rna(const char* dna) {
    char* rna = calloc(20, sizeof(char));
    int i = 0;

    while (*(dna + i)) {
        switch (*(dna + i)) {
            case 'G':
                *(rna + i) = 'C';
                break;
            case 'C':
                *(rna + i) = 'G';
                break;
            case 'T':
                *(rna + i) = 'A';
                break;
            case 'A':
                *(rna + i) = 'U';
                break;
        }
        i++;
    }
    
    return rna;
}
