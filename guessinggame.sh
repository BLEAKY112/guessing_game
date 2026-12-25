#!/usr/bin/env bash

ask_guess() {
  echo "Combien de fichiers se trouvent dans le répertoire courant ?"
  read -r guess
}

target=$(ls -1 | wc -l)
guess=-1

while [[ "$guess" -ne "$target" ]]; do
  ask_guess
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Veuillez entrer un nombre valide."
  elif [[ "$guess" -lt "$target" ]]; then
    echo "Trop bas, réessayez."
  elif [[ "$guess" -gt "$target" ]]; then
    echo "Trop haut, réessayez."
  fi
done

echo "Félicitations ! C'est le bon nombre de fichiers ($target)."
