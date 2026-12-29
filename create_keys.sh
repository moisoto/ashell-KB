#!/bin/sh

run_validations()
{

  if [ "$#" -ne 1 ]; then
    echo "Error: Expected parameter missing." >&2
    exit 1
  fi

  local wrk_dir=$1

  case "$APPNAME" in
    a-Shell*) ;;
    *)
    echo "This script must be run inside a-Shell. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
    exit 1
    ;;
  esac

  if [ ! -d "$wrk_dir" ]; then
    echo "Working directory not found. Aborted." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
    exit 1
  fi

}

# Global Variables
device="$(uname -m)"
wrk_dir="$HOME/Documents"
key_path="Documents/.ssh/id_ed25519"
key_loc="$HOME/$key_path"
git_config="$wrk_dir/.gitconfig"
run_validations "$wrk_dir"

## -- Main --

echo
echo "This script will create an SSH key pair for a-shell and configure lg2 user.identity"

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

ssh_dir="$wrk_dir/.ssh"

if [ ! -d "$ssh_dir" ]; then
  echo "Creating .ssh folder"
  mkdir -p "$ssh_dir" || exit 1
fi
chmod 700 "$ssh_dir" || exit 1


if [ ! -f "$key_loc" ]; then
  echo "Creating SSH Keypair..." | awk '{print "\n\033[38;2;166;200;255m" $0 "\033[0m"}'
  comment="${1:-$device}"
  ssh-keygen -t ed25519 \
    -C "$comment" \
    -f "$key_loc" || exit 1
else
  echo "SSH key already exists. Reusing it."
fi


if [ -f "$key_loc" ]; then
  chmod 600 "$key_loc"
else
  echo "Private key not found. Could not configure lg2." | awk '{print "\033[38;5;217m" $0 "\033[0m\n"}'
  exit 1
fi

if [ ! -f "$git_config" ]; then
  echo "Configuring user.identityFile" | awk '{print "\n\033[38;2;166;200;255m" $0 "\033[0m"}'

  cat > "$git_config" <<EOF
[user]
    identityFile = ~/$key_path
EOF
  echo "done."
else
  echo "Global Git configuration already exists. Skipping."
fi
echo
