

def processGuess(theAnswer, theGuess):
  position = 0
  correct = 0
  wrong = 0
  for letter in theGuess:
    if letter == theAnswer[position]:
      correct += 1
    elif letter in theAnswer:
      wrong += 1
    else:
      wrong += 0
    position += 1
  print(correct)
  print(wrong)
  

words = input()
    
        
guess=input()

processGuess(words, guess)



