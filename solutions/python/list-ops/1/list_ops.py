def append(list1, list2):
    list1.extend(list2)
    return list1


def concat(lists):
    list = []
    for i in lists:
        list.extend(i)
    return list


def filter(function, list):
    return [i for i in list if function(i)]


def length(list):
    return len(list)


def map(function, list):
    return [function(i) for i in list]


def foldl(function, list, initial):
    for i in list:
        initial = function(initial, i)
    return initial


def foldr(function, list, initial):
    for i in list[::-1]:
        initial = function(initial, i)
    return initial


def reverse(list):
    return list[::-1]
