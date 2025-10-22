#!/bin/bash

checkRiddle() {
  echo "I am the shell troll... Solve my riddle!"
  echo
  echo "I am 5'9\""
  echo
  echo "Who am I?"
  echo
  read -r answer
  answer=$(echo "$answer" | tr '[:upper:]' '[:lower:]')

  if [ "$answer" = "ethan" ]; then
    echo "Correct... Granting access."
    exec /bin/bash
  else
    echo "Incorrect!!! Try again."
    sleep 3
    clear
    checkRiddle
  fi
}

clear
checkRiddle
