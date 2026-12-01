#include "list_ops.h"

// constructs a new list
list_t* new_list(size_t length, list_element_t elements[]) {
    list_t* list = (list_t*)malloc(sizeof(size_t) + length*sizeof(list_element_t*));

    list->length = length;
    
    for (size_t i = 0; i < length; i++) {
        list->elements[i] = elements[i];
    }
    
    return list;
}

// append entries to a list and return the new list
list_t* append_list(list_t* list1, list_t* list2) {
    size_t i = 0,
           j;
    list_t* new_list = (list_t*)malloc(sizeof(size_t)
                                       + list1->length*sizeof(list_element_t*)
                                       + list2->length*sizeof(list_element_t*));

    new_list->length = list1->length + list2->length;
    
    for (j = 0; j < list1->length; i++, j++) {
        new_list->elements[i] = list1->elements[j];
    }
    for (j = 0; j < list2->length; i++, j++) {
        new_list->elements[i] = list2->elements[j];
    }
    
    return new_list;
}

// filter list returning only values that satisfy the filter function
list_t* filter_list(list_t* list, bool (*filter)(list_element_t)) {
    list_t* new_list;
    size_t new_length = 0,
           i;
    
    for (i = 0; i < list->length; i++) {
        if (filter(list->elements[i])) {
            new_length++;
        }
    }

    new_list = (list_t*)malloc(sizeof(size_t) + new_length*sizeof(list_element_t*));
    new_list->length = new_length;

    new_length = 0;
    for (i = 0; i < list->length; i++) {
        if (filter(list->elements[i])) {
            new_list->elements[new_length++] = list->elements[i];
        }
    }
    
    return new_list;
}

// returns the length of the list
size_t length_list(list_t *list) {
    return list->length;
}

// return a list of elements whose values equal the list value transformed by
// the mapping function
list_t *map_list(list_t *list, list_element_t (*map)(list_element_t)) {
    list_t* new_list = (list_t*)malloc(sizeof(size_t) + list->length*sizeof(list_element_t*));

    new_list->length = list->length;

    for (size_t i = 0; i < new_list->length; i++) {
        new_list->elements[i] = map(list->elements[i]);
    }
    
    return new_list;
}

// folds (reduces) the given list from the left with a function
list_element_t foldl_list(list_t* list,
                          list_element_t initial,
                          list_element_t (*foldl)(list_element_t, list_element_t)) {
    for (size_t i = 0; i < list->length; i++) {
        initial = foldl(initial, list->elements[i]);
    }
    
    return initial;
}

// folds (reduces) the given list from the right with a function
list_element_t foldr_list(list_t* list,
                          list_element_t initial,
                          list_element_t (*foldr)(list_element_t, list_element_t)) {
    for (size_t i = 0; i < list->length; i++) {
        if (i == 0 && initial == list->elements[list->length - 1]) 
            continue;
        initial = foldr(initial, list->elements[list->length - i - 1]);
    }
    
    return initial;
}

// reverse the elements of the list
list_t *reverse_list(list_t *list) {
    list_t* new_list = (list_t*)malloc(sizeof(size_t) + list->length*sizeof(list_element_t*));

    new_list->length = list->length;

    for (size_t i = 0; i < new_list->length / 2; i++) {
        new_list->elements[i] = list->elements[new_list->length - i - 1];
        new_list->elements[new_list->length - i - 1] = list->elements[i];
    }

    if (list->length % 2 == 1) {
        new_list->elements[new_list->length / 2 + 1] = list->elements[new_list->length / 2 + 1];
    }
    
    return new_list;
}

// destroy the entire list
// list will be a dangling pointer after calling this method on it
void delete_list(list_t *list) {
    free(list);
}
