#include <stddef.h>
#include <stdint.h>

#ifndef CIRCULAR_BUFFER_H
#define CIRCULAR_BUFFER_H

typedef int buffer_value_t;
typedef struct {
    size_t capacity;
    buffer_value_t* buffer;
    size_t index;
    size_t oldest;
} circular_buffer_t;

circular_buffer_t* new_circular_buffer(size_t);

int16_t read(circular_buffer_t*, buffer_value_t*);

int16_t write(circular_buffer_t*, buffer_value_t);

int16_t overwrite(circular_buffer_t*, buffer_value_t);

int16_t clear_buffer(circular_buffer_t*);

int16_t delete_buffer(circular_buffer_t*);

#endif
