# 1 Ricerca lineare, nella versione base.
# 2 Ricerca lineare che si ferma appena incontra un valore maggiore del cercato.
# 3 Ricerca binaria, nella versione base.
# 4 Ricerca binaria che, se il valore compare più volte, trova la prima occorrenza.

array = [12,33,64,2,43,555,9,10,57,89,100,101,102,103,104,105,10,33,33,33,33,33,33,33,33,33,33,33,33,33,]

orderedArray = sorted(array)

def linear(array, target):
    count = 0
    for i in range(len(array)):
        count += 1
        # print(array[i])
        if array[i] == target:
            return f"LINEAR\nFOUND: {array[i]}, INDEX: {i}, ITERATIONS: {count}"
            # return i
    # return f"LINEAR\nNOT FOUND: {target}"
    return -1

def linear_up(array, target):
    count = 0
    for i in range(len(array)):
        count += 1
        # print(array[i])
        if array[i] > target:
            # return f"LINEAR_UP\nNOT FOUND: {target}"
            return -1
        elif array[i] == target:
            return f"LINEAR_UP\nFOUND: {array[i]}, INDEX: {i}, ITERATIONS: {count}"
            # return i
    return -1

def binary(array, target):
    low = 0
    high = len(array) - 1
    count = 0
    while low <= high:
        count += 1
        # print(f"LOW: {low}, VALUE: {array[low]}\nHIGH: {high}, VALUE: {array[high]}")
        mid = (low + high) // 2
        if array[mid] == target:
            return f"BINARY\nFOUND: {array[mid]}, INDEX: {mid}, ITERATIONS: {count}"
            # return mid
        elif array[mid] < target:
            low = mid + 1
        else:
            high = mid - 1
    # return f"BINARY\nNOT FOUND: {target}"
    return -1

def binary_excl(array, target):
    low = 0
    high = len(array) - 1
    count = 0
    while low <= high:
        # print(f"LOW: {low}, VALUE: {array[low]}\nHIGH: {high}, VALUE: {array[high]}")
        mid = (low + high) // 2
        count += 1
        if array[mid] == target:
            # return f"BINARY\nFOUND: {array[mid]}"
            match_low = mid - 1
            match_up = mid + 1
            while (array[match_low] == array[mid] or array[match_up] == array[mid]):
                count += 1
                if (array[match_low] == target):
                    match_low -= 1
                if (array[match_up] == target):
                    match_up += 1
            
            return f"BINARY_EXCL\nFOUND: {target}, INDEX: {match_low + 1}, ITERATIONS: {count}"
            # return match_low + 1
        elif array[mid] < target:
            low = mid + 1
        else:
            high = mid - 1
    # return f"BINARY_EXCL\nNOT FOUND: {target}"
    return -1

print(orderedArray)

result1 = linear(orderedArray, int(input("Enter a number to search for (LINEAR): ").strip()))
print(result1)

result2 = linear_up(orderedArray, int(input("Enter a number to search for(LINEAUR_UP): ").strip()))
print(result2)

result3 = binary(orderedArray, int(input("Enter a number to search for(BINARY): ").strip()))
print(result3)

result4 = binary_excl(orderedArray, int(input("Enter a number to search for(BINARY_EXCL): ").strip()))
print(result4)