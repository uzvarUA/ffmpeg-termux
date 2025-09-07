#!/data/data/com.termux/files/usr/bin/bash

# Значення яскравості: 0.7 означає темніше на 30%
BRIGHTNESS=0.7

for file in *.mp4; do
  base="${file%.*}"
  output="${base}_1.mp4"

  # Обчислюємо значення для фільтра ffmpeg
  BRIGHTNESS_FILTER=$(awk "BEGIN {print $BRIGHTNESS - 1}")

  ffmpeg -i "$file" \
    -vf "eq=brightness=$BRIGHTNESS_FILTER" \
    -c:a copy "$output"
done
