#!/bin/bash

readonly PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

normalize_guess()
{
  if [[ $GUESS =~ ^[+]?[0-9]+$ ]]
  then
    GUESS=${GUESS#+}
    GUESS=$((10#$GUESS))
  elif [[ $GUESS =~ ^-[0-9]+$ ]]
  then
    DIGITS=${GUESS#-}
    GUESS=$((-10#$DIGITS))
  fi
}

echo "Enter your username:"
read USERNAME

ESCAPED_USERNAME=$(printf "%s" "$USERNAME" | sed "s/'/''/g")
USER_DATA=$($PSQL "SELECT games_played,best_game FROM users WHERE username='$ESCAPED_USERNAME';")

if [[ -n $USER_DATA ]]
then
  IFS='|' read GAMES_PLAYED BEST_GAME <<< "$USER_DATA"
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
else
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username) VALUES('$ESCAPED_USERNAME');" >/dev/null
  GAMES_PLAYED=0
  BEST_GAME=
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
NUMBER_OF_GUESSES=0

echo "Guess the secret number between 1 and 1000:"
while true
do
  read GUESS

  if [[ ! $GUESS =~ ^[+-]?[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  normalize_guess

  ((NUMBER_OF_GUESSES++))

  if (( GUESS == SECRET_NUMBER ))
  then
    break
  elif (( GUESS > SECRET_NUMBER ))
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

if [[ $BEST_GAME == "" || $NUMBER_OF_GUESSES -lt $BEST_GAME ]]
then
  BEST_GAME=$NUMBER_OF_GUESSES
fi

GAMES_PLAYED=$((GAMES_PLAYED + 1))
$PSQL "UPDATE users SET games_played=$GAMES_PLAYED,best_game=$BEST_GAME WHERE username='$ESCAPED_USERNAME';" >/dev/null
