import random

def User_Guesses_Game_Output(game_word, user_guess):
  position = 0
  game_response = ""
  for letter in user_guess:
    if letter == game_word[position]:
      game_response +=user_guess[position].upper()
    elif letter in game_word:
      game_response += user_guess[position].lower()
    else:
      game_response += "-"
    position += 1
  print(game_response)
  return game_response == user_guess[0:5].upper()

print("To play Wordle,")
print("Type YES if you want to quess from a list of words loaded by you ?")
print("And type NO if you want to use words given by the game")

YesorNo=input()

YesorNo=YesorNo.upper()

if YesorNo== "YES" :
    

    print("Type in your 5-letter words and Press ### to stop (Not case sensitive)")


    word_list = []
    words=input()
    
    if words == "###":
        
        print("Your first Entry can not be  ###,  ")
        print("Type in your 5-letter words and Press ### to stop (Not case sensitive)")
        words=input()
        
        
    
    while words !="###":
        
        if len(words) != 5:
            print("Please enter a 5 letter word to load (Not case sensitive)")
            words = input()
            words = words.upper()
            word_list.append(words)
            
    
            
        else :
                words = input()
                words = words.upper()
                word_list.append(words)
      
elif YesorNo.upper()== "NO":
    print("You chose to use words given by a computer")
    word_list = ['happy', 'awake', 'blush', 'focal', 'vocal', 'evade', 'naval', 'serve', 'model', 'design', 'grade', 'quiet', 'quite', 'bench', 'major', 'minor', 'fresh', 'crust', 'stool', 'colon', 'marry', 'react', 'pride', 'floss', 'staff', 'paper']
    
else:
    print("Invalid Entry")
    print("A game will use words given by a computer")
    word_list = ['happy', 'awake', 'blush', 'focal', 'vocal', 'evade', 'naval', 'serve', 'model', 'design', 'grade', 'quiet', 'quite', 'bench', 'major', 'minor', 'fresh', 'crust', 'stool', 'colon', 'marry', 'react', 'pride', 'floss', 'staff', 'paper']
               
          
      
  
  
    
    
    
#Using random module to select hidden word

answer = random.choice(word_list)
answer=answer.upper()
print(answer)

# Initializing my counts

count_of_guesses = 0
guessed_correctly = False

while count_of_guesses < 6 and not guessed_correctly:
    
  # A code to get a guess word from a user
  guess = input("Type-in your 5-letter guess word and press enter (Not case sensitive):\n")
  guess =guess.upper()
  print("You have guessed", guess)
  count_of_guesses += 1


  # Calling our only function
  guessed_correctly = User_Guesses_Game_Output(answer, guess)


# code to change count of guesses to ordinal numbers

if count_of_guesses == 1:
    count_of_guesses ="1st"
    
elif count_of_guesses == 2:
    count_of_guesses ="2nd"

elif count_of_guesses == 3:
    count_of_guesses ="3rd"

elif count_of_guesses == 4:
    count_of_guesses ="4th"

elif count_of_guesses == 5:
    count_of_guesses ="5th"    

else :
    count_of_guesses ="6th"
    
#Code to display end of the game

    
if guessed_correctly:
  print("Congratulations! You guessed the correct word in your", count_of_guesses, "Attempts")
else:
  print("Unfortunetely, you have used up your allowed 6 guesses...the correct word is", answer)
