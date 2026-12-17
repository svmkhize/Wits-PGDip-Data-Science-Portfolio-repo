

def processGuess(theAnswer, theGuess):
  position = 0
  clue = ""
  
  for letter in theGuess:
    if letter == theAnswer[position]:
      clue+= theGuess[position]
    elif letter in theAnswer:
      clue += theGuess[position].lower()
    else:
      clue += "."
    position += 1
  print(clue)
  
  

words = input()
    
        
guess=input()

processGuess(words, guess)



