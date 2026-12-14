#!/bin/bash
# guessinggame.sh - guess how many files are in the current directory

function count_files {
  ls | wc -l
}

number=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $number ]]
do
  read -p "Enter your guess: " guess
  if ! [[ $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a valid whole number."
    guess=-1
  elif [[ $guess -lt $number ]]
  then
    echo "Your guess is too low. Try again!"
  elif [[ $guess -gt $number ]]
  then
    echo "Your guess is too high. Try again!"
  else
    echo "Congratulations! You guessed correctly!"
  fi
done
