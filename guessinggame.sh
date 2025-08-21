# Go to your OS folder
cd ~/OneDrive/Desktop/OS

# Rename the wrongly-named folder guessinggame.sh → guessinggame
mv guessinggame.sh guessinggame

# Enter the folder
cd guessinggame

# Create the script file
cat > guessinggame.sh << 'EOF'
#!/usr/bin/env bash
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

correct=$(ls -1 | wc -l)

while true; do
  echo -n "Enter your guess: "
  read guess
  if ! [[ $guess =~ ^[0-9]+$ ]]; then
    echo "Please enter a positive integer."
    continue
  fi
  if (( guess < correct )); then
    echo "Too low! Try again."
  elif (( guess > correct )); then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed it right: $correct files."
    break
  fi
done
EOF

# Make it executable
chmod +x guessinggame.sh

# Run it to test
bash guessinggame.sh
