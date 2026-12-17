
list = list()
words = input()

while len(words) == 5 and words != "###":
    
    list.append(words)
    words = input()


words=input()

if words in list :
    print("Valid")
    
elif words =="###" :
    print("Invalid")
    
else:
    print("Invalid")    
