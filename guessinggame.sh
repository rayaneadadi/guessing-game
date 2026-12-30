#!/usr/bin/env bash

count_files() {
  ls -1 | wc -l
}

target=$(count_files)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ "$guess" -ne "$target" ]]; do
  read -r -p "Votre estimation : " guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Veuillez entrer un nombre entier positif."
  elif [[ "$guess" -lt "$target" ]]; then
    echo "Trop bas, essayez encore."
  elif [[ "$guess" -gt "$target" ]]; then
    echo "Trop élevé, essayez encore."
  fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers ($target)."
