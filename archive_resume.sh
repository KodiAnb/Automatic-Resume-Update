#!/bin/bash

LOCAL="$HOME/Documents/Resumes:CoverLetter"
DRIVE="$HOME/Library/CloudStorage/GoogleDrive-kodianbara@gmail.com/My Drive/KodiResume"
DOWNLOADS="$HOME/Downloads"


archive_resume() {
  local folder="$1"
  local current="$folder/KodiResume.pdf"

  if [ ! -f "$current" ]; then
    echo "No KodiResume.pdf in $folder, skipping."
    return
  fi

  local date_str
  date_str=$(stat -f "%Sm" -t "%Y-%m-%d" "$current")
  local archive="$folder/KodiResume_$date_str.pdf"

  # Don't overwrite an existing archive from the same day
  if [ -e "$archive" ]; then
    archive="$folder/KodiResume_${date_str}_$(date +%H%M%S).pdf"
  fi

  mv "$current" "$archive"
  echo "Archived to $archive"
}

shopt -s nullglob nocaseglob

NEW=""
for f in "$DOWNLOADS"/kodiresume*.pdf; do
  if [ -z "$NEW" ] || [ "$f" -nt "$NEW" ]; then
    NEW="$f"
  fi
done

if [ -z "$NEW" ]; then
  echo "No new resume in $DOWNLOADS, nothing to do."
  exit 0
fi

archive_resume "$LOCAL"
archive_resume "$DRIVE"

if cp "$NEW" "$LOCAL/KodiResume.pdf" && cp "$NEW" "$DRIVE/KodiResume.pdf"; then
  rm "$NEW"
  echo "Updated resume from $NEW"
else
  echo "Copy failed, leaving $NEW in place." >&2
  exit 1
fi