#!/bin/sh

# Only run on a-Shell
case "$APPNAME" in
  a-Shell*) ;;
  *)
  echo "This script must be run inside a-Shell. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
  exit 1
  ;;
esac


cloud_dir=~cloud
def_dir="ashell-KB"
src_dir="$HOME/Documents"
dst_dir="${1:-$cloud_dir/$def_dir}"

if [ -d "$dst_dir" ]; then
  echo "Destination folder already exist! Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m"}'
  exit 1
fi

# Use positional parameters to emulate an array
set -- ".profile" ".vimrc" "packages.sh" "update-kb.sh" "bin/glowp" "bin/imgcat" "bin/git" "bin/checkmark"

echo
echo "Destination Folder set to:"
echo "$dst_dir" | awk '{print "\033[38;2;166;200;255m" $0 "\033[0m\n"}'
echo
echo "This script will copy the following files into destination folder:"
echo "$@" | awk '{print "\033[38;2;166;200;255m" $0 "\033[0m\n"}'

read -r -p "Do you want to continue? [y/N] " answer

case "$answer" in
    [yY]|[yY][eE][sS])
        echo "Proceeding..." | awk '{print "\033[38;2;166;200;255m" $0 "\033[0m\n"}'
        ;;
    *)
        echo "Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
        exit 0
        ;;
esac

# Create folders if they don't exist
mkdir -p $dst_dir/files/bin
mkdir -p $dst_dir/bk/bin

# Backup if files folder is not empty
if [ ! -z "$(ls -A "$dst_dir/files")" ]; then
  echo "Backing Up Files..."
  cp -r $dst_dir/files/* $dst_dir/bk/
  echo "done."
  echo
fi

for file in "$@"; do

  # Replace leading . into dot_ if present
  case "$file" in
    .*) dest_file="dot_${file#.}" ;;
    *)  dest_file="$file" ;;
  esac

  if [ -f $src_dir/$file ]; then
    echo "Copying $file into $dest_file..."
    cp $src_dir/$file $dst_dir/files/$dest_file
    echo "done."
  else
    echo "File $file not found!" | awk '{print "\033[38;5;217m" $0 "\033[0m"}'
  fi
  echo

done
