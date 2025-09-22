#!/bin/bash

FIRSTNAME="Nicholas"
LASTNAME="Yeung"

# Ensure Homebrew is installed
if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is not installed. Please install it first from https://brew.sh/"
    exit 1
fi

# Ensure ffmpeg is installed
if ! command -v ffmpeg >/dev/null 2>&1; then
    echo "Installing ffmpeg..."
    brew install ffmpeg
fi

# Ensure img2pdf is installed
if ! command -v img2pdf >/dev/null 2>&1; then
    echo "Installing img2pdf..."
    brew install img2pdf
fi

# Prompt for m
read -p "Enter the activity number: " m

# Make a temp dir for processed images
tmpdir=$(mktemp -d)

# Loop over act*.jpg and act*.png in sorted order
i=1
for img in act*.jpg act*.png; do
    if [[ -f "$img" ]]; then
        out="$tmpdir/output${i}.jpg"
        echo "Processing $img -> $out"
        ffmpeg -i "$img" -q:v 5 "$out" -y >/dev/null 2>&1
        i=$((i+1))
    fi
done

# Collect all output images
outputs=$(ls "$tmpdir"/output*.jpg | sort -V)

# Make the PDF
outfile="Activity${m}_${FIRSTNAME}_${LASTNAME}.pdf"
echo "Creating $outfile"
img2pdf $outputs -o "$outfile"

# Clean up
rm -r "$tmpdir"
echo "Done!"

