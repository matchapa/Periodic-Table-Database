if [[ ! $1 =~ ^[0-9]+$ ]] 
# string is not a number
then
  echo "something else"
else
  echo "number"
fi