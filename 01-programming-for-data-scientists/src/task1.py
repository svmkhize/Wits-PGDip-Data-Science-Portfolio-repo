

list = list()
words = input()

while len(words) == 5 and words != "###":
    
    list.append(words)
    words = input()
    

print(len(list))
