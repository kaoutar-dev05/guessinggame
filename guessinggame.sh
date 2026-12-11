
#!/bin/bash

# Function to count files in the current directory
function count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the total number of files
total=$(count_files)

# Display the welcome message
echo "Welcome to the Guessing Game!"

# Initialize the guess
guess=0

# Loop until the user guesses correctly
while [ "$guess" -ne "$total" ]
do
    echo "How many files are in the current directory?"
    read guess

    # Check the user's answer
    if [ "$guess" -lt "$total" ]
    then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$total" ]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed correctly!"
    fi
done

echo "Game over!"
