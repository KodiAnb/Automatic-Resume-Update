#!/bin/bash

# Local folder where resumes are stored
LOCAL="$HOME/Documents/Resumes:CoverLetter" 
 #same thing for on drive
DRIVE="$HOME/Library/CloudStorage/GoogleDrive-kodianbara@gmail.com/My Drive/KodiResume"
# Folder where new downloads land
DOWNLOADS="$HOME/Downloads" 

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}
notify() {
  osascript -e "display notification \"$1\" with title \"Resume script\""
}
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
  log "Updated resume from $NEW"
  notify "Resume updated in local folder and Drive."

else
  log "Copy failed, leaving $NEW in place." >&2
  notify "Copy failed. Your download was left in Downloads."
  exit 1
fi