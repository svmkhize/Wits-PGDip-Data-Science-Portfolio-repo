

def processGuess(theAnswer, theGuess):
  position = 0
  clue = 0
  for letter in theGuess:
    if letter == theAnswer[position]:
      clue += 1
    elif letter in theAnswer:
      clue += 0
    else:
      clue += 0
    position += 1
  print(clue)
  

words = input()
    
        
guess=input()

processGuess(words, guess)



