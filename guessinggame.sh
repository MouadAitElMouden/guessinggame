#!/usr/bin/env bash

count_files() {
  ls -1 | wc -l
}

target=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ "$guess" -ne "$target" ]]; do
  read -r -p "Enter your guess: " guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid non-negative number."
  elif [[ "$guess" -lt "$target" ]]; then
    echo "Too low. Try again."
  elif [[ "$guess" -gt "$target" ]]; then
    echo "Too high. Try again."
  else
    echo "Congratulations! You guessed the correct number ($target)."
  fi
done
