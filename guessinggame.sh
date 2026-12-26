
#!/bin/bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

files=$(count_files)

echo "Guess the number of files in the current directory."

while true
do
    echo "Enter your guess:"
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$files" ]
    then
        echo "Too low. Try again."
    elif [ "$guess" -gt "$files" ]
    then
        echo "Too high. Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done