#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo -e "Please provide an element as an argument."
else
  # Acepto numeros, 1 o varios caracteres y busco
  echo -e "You selected: $1\n"

  # if not a number
  if [[ ! $1 =~ ^[0-9]+$ ]] 
  then # search for name or symbol
    ELEMENT_RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p ON e.atomic_number = p.atomic_number JOIN types t ON p.type_id = t.type_id WHERE (e.name = '$1' OR e.symbol = '$1');")
  else # search for atomic_mass
    ELEMENT_RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p ON e.atomic_number = p.atomic_number JOIN types t ON p.type_id = t.type_id WHERE (e.atomic_number = $1);")
  fi

  echo -e "RESULTADOS:\n$ELEMENT_RESULT\n"
  if [[ -z $ELEMENT_RESULT ]]
  then
    echo -e "I could not find that element in the database."
  else
    echo "I found the element: $1"
  fi
fi
