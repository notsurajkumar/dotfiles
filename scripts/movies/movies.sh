#!/bin/bash

dir='/home/rudra/Videos/movies'

# extracting all names with directories & extensions
raw_names=$(find "$dir" -type f \( -iname "*.mkv" -o -iname "*.mp4" -o -iname "*.webm" \))

# removing directories
names=$(
while IFS= read -r line; do
  echo "$line" | rev | cut -d '/' -f1 | rev
done <<< "$raw_names"
)

# removing extension
no_ext=$(
while IFS= read -r line; do
  echo "$line" | rev | cut -d '.' -f1 --complement | rev
done <<< "$names"
)

# selecting via rofi
selected=$(echo "$no_ext" | sort | rofi -dmenu -theme-str 'listview { columns : 1; }' -theme-str 'element-icon { enabled : false; }' -i -p "Movie  ")

if [[ -z $selected ]]; then
  exit
else

  # reverse seraching to get extension
  ext_name=$(grep -w -m 1 "$selected" <<< "$names")

  # reverse seraching to get directory
  final_dir=$(grep "$ext_name" <<< "$raw_names")

  # launching with vlc/mpv
  player=$(printf "VLC\nMPV" | rofi -dmenu -theme-str 'listview { columns : 1; }' -theme-str 'element-icon { enabled : false; }' -i -p "Player  ")

  if [[ $player == 'MPV' ]]; then
    mpv "$final_dir" & disown
  else
    QT_SCALE_FACTOR=1.5 vlc "$final_dir" & disown
  fi

fi
