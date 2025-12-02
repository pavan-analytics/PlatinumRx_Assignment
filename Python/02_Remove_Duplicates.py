def remove_duplicates(text):
    result = ""
    for char in text:
        if char not in result:
            result += char
    return result


# Test cases
print(remove_duplicates("banana"))
print(remove_duplicates("mississippi"))
print(remove_duplicates("aabbccdd"))
