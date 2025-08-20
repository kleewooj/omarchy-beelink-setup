#!/usr/bin/env bash

# === Config file paths for 27-inch ===
CONFIG1_27="$HOME/src/config/config-27inch"
CONFIG2_27="$HOME/src/config/style-27.css"

# === Config file paths for 32-inch ===
CONFIG1_32="$HOME/src/config/config-32inch"
CONFIG2_32="$HOME/src/config/style-32.css"

# === Target locations ===
CONFIG1_TARGET="$HOME/.config/ghostty/config"
CONFIG2_TARGET="$HOME/.config/waybar/style.css"

# --- Detect primary monitor physical size ---
read WIDTH_MM HEIGHT_MM <<< $(xrandr | awk '/ connected primary/ {print $(NF-2), $NF}' | tr -d 'mm')

# Fallback: use first connected monitor if no "primary"
if [ -z "$WIDTH_MM" ] || [ -z "$HEIGHT_MM" ]; then
    read WIDTH_MM HEIGHT_MM <<< $(xrandr | awk '/ connected/ {print $(NF-2), $NF; exit}' | tr -d 'mm')
fi

# Convert mm → inches
WIDTH_IN=$(echo "$WIDTH_MM / 25.4" | bc -l)
HEIGHT_IN=$(echo "$HEIGHT_MM / 25.4" | bc -l)

# Calculate diagonal size
DIAGONAL=$(echo "scale=1; sqrt($WIDTH_IN^2 + $HEIGHT_IN^2)" | bc -l)

echo "Detected monitor size: ${DIAGONAL}\""

# --- Apply configs based on monitor size ---
if (( $(echo "$DIAGONAL > 26 && $DIAGONAL < 28" | bc -l) )); then
    echo "Applying 27-inch configs..."
    cp "$CONFIG1_27" "$CONFIG1_TARGET"
    cp "$CONFIG2_27" "$CONFIG2_TARGET"
elif (( $(echo "$DIAGONAL > 31 && $DIAGONAL < 33" | bc -l) )); then
    echo "Applying 32-inch configs..."
    cp "$CONFIG1_32" "$CONFIG1_TARGET"
    cp "$CONFIG2_32" "$CONFIG2_TARGET"
else
    echo "Unknown monitor size ($DIAGONAL\") - no configs applied."
fi
