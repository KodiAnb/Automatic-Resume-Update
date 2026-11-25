#!/bin/bash

LOCAL="$HOME/Documents/Purdue/CS19300/ResumeChecker"
DRIVE="$HOME/Library/CloudStorage/GoogleDrive-kodianbara@gmail.com"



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

archive_resume "$LOCAL"
archive_resume "$DRIVE"