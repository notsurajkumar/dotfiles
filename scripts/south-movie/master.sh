#!/bin/bash

choice=$(gum choose "Play Movies" "RANDOM" "Add/Remove Movies" --header="Select a option to execute")

if [[ $choice == "Add/Remove Movies" ]]; then
  bash /home/rudra/scripts/south-movie/edit.sh
elif [[ $choice == "RANDOM" ]]; then
  bash /home/rudra/scripts/south-movie/random.sh
elif [[ $choice == "Play Movies" ]]; then
  bash /home/rudra/scripts/south-movie/play.sh
fi
