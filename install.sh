#!/bin/sh

run_validations()
{

  if [ "$#" -ne 3 ]; then
    echo "Error: Expected 3 parameters, received $#." >&2
    exit 1
  fi

  local src="$1"
  local dst="$2"
  local bak="$3"

  if [ ! -d "$src" ]; then
    echo "Source folder not found. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
    exit 0
  fi

  if [ ! -d "$dst" ]; then
    echo "Destination folder not found. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
    exit 0
  fi

  case "$APPNAME" in
    a-Shell*) ;;
    *)
    echo "This script must be run inside a-Shell. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
    exit 0
    ;;
  esac

  mkdir -p "$bak" || exit 1

}

copy_recursive()
{
  if [ "$#" -ne 3 ]; then
    echo "Error: Expected 3 parameters, received $#." >&2
    exit 1
  fi

  local src="$1"
  local dst="$2"
  local bak="$3"
  local file name

  # Create the destination directory.
  mkdir -p "$dst" || exit 1

  for file in "$src"/* "$src"/.[!.]* "$src"/..?*; do
    [ -e "$file" ] || continue

    name=${file##*/}

    # Convert the dot_ prefix into a dot.
    case "$name" in
      dot_*) name=".${name#dot_}" ;;
    esac

    # Recursively process subdirectories.
    if [ -d "$file" ]; then
      copy_recursive "$file" "$dst/$name" "$bak/$name"
      continue
    fi

    # Back up the existing destination file.
    if [ -e "$dst/$name" ]; then
      mkdir -p "$bak" || exit 1

      if ! cp -p "$dst/$name" "$bak/$name"; then
        echo "Backup failed: $dst/$name" >&2
        exit 1
      fi

      echo "Backed up: $name"
    fi

    # Copy the new file.
    if ! cp -p "$file" "$dst/$name"; then
      echo "Copy failed: $file" >&2
      exit 1
    fi

    echo "Installed: $name" | awk '{print "\033[38;2;76;175;80m" $0 "\033[0m\n"}'
  done
}

# Global Variables
bak_folder="originals"
src_folder="files"
dst_folder="$HOME/Documents"

run_validations "$src_folder" "$dst_folder" "$bak_folder"

## -- Main --
echo
echo "This script will update the a-shell configuration and utilities."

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

copy_recursive "$src_folder" "$dst_folder" "$bak_folder"
