#!/bin/sh

# Only run on a-Shell
case "$APPNAME" in
  a-Shell*) ;;
  *)
  echo "This script must be run inside a-Shell. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
  exit 1
  ;;
esac

# Use positional parameters to emulate an array
set -- "bat" "coreutils" "glow" "llvm-22" "which" "printf" "rg" "yq"

echo
echo "This script will install these packages:"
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

for package in "$@"; do

  echo "Installing package $package..."
  pkg install $package
  echo

done
