#include "circular_buffer.h"
#include <stdlib.h>
#include <errno.h>

circular_buffer_t* new_circular_buffer(size_t capacity) {
    circular_buffer_t* buffer = (circular_buffer_t*)malloc(sizeof(circular_buffer_t));
    
    buffer->capacity = capacity;
    buffer->buffer = (buffer_value_t*)malloc(sizeof(buffer_value_t) * capacity);
    buffer->index = 0;
    buffer->oldest = 0;

    return buffer;
}

int16_t read(circular_buffer_t* buffer, buffer_value_t* value) {
    if (buffer->index <= buffer->oldest) {
        errno = ENODATA;
        return EXIT_FAILURE;
    }

    *value = buffer->buffer[buffer->oldest++ % buffer->capacity];
    
    return EXIT_SUCCESS;
}

int16_t write(circular_buffer_t* buffer, buffer_value_t value) {
    if ((buffer->index - buffer->oldest) >= buffer->capacity) {
        errno = ENOBUFS;
        return EXIT_FAILURE;
    }
    
    buffer->buffer[buffer->index++ % buffer->capacity] = value;
        
    return EXIT_SUCCESS;
}

int16_t overwrite(circular_buffer_t* buffer, buffer_value_t value) {
    if ((buffer->index - buffer->capacity) == buffer->oldest) {
        buffer->oldest++;
    }
    
    buffer->buffer[buffer->index++ % buffer->capacity] = value;
    return EXIT_SUCCESS;
}

int16_t clear_buffer(circular_buffer_t* buffer) {
    buffer->index = 0;
    buffer->oldest = 0;
    
    return EXIT_SUCCESS;
}

int16_t delete_buffer(circular_buffer_t* buffer) {
    free(buffer->buffer);
    free(buffer);
    
    return EXIT_SUCCESS;
}
