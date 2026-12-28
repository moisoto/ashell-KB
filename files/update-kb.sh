#!/bin/sh

echo "Updating Knowledge Base..." | awk '{print "\033[38;2;166;200;255m" $0 "\033[0m\n"}'

source="$HOME/Documents"
dest="ashell-KB"
jump cloud

if [ ! -d "$dest" ]; then
  echo "Folder $dest not found!" | awk '{print "\033[38;5;217m" $0 "\033[0m"}'
  exit 1
fi

# Create folders if they don't exist
mkdir -p $dest/files/bin
mkdir -p $dest/bk/bin

# Backup if files folder is not empty
if [ ! -z "$(ls -A "$dest/files")" ]; then
  echo "Backing Up Files..."
  cp -r $dest/files/* $dest/bk/
  echo "done."
  echo
fi

# Use positional parameters to emulate an array
set -- ".profile" ".vimrc" "packages.sh" "update-kb.sh" "bin/glowp" "bin/imgcat" "bin/git"

for file in "$@"; do

  # Replace leading . into dot_ if present
  case "$file" in
    .*) dest_file="dot_${file#.}" ;;
    *)  dest_file="$file" ;;
  esac

  if [ -f $source/$file ]; then
    echo "Copying $file into $dest_file..."
    cp $source/$file $dest/files/$dest_file
    echo "done."
  else
    echo "File $file not found!" | awk '{print "\033[38;5;217m" $0 "\033[0m"}'
  fi
  echo

done
