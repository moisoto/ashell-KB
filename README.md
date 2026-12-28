
# a-shell Knowledge Base

[a-shell](https://holzschu.github.io/a-Shell_iOS/) is a Native terminal app for iPad that runs a command intepreter based on `ios_system`.

Some utilities are compiled using native ARM64 codes, other use WebAssembly.

The command interpreter is dash. You can install additional apps using the `pkg` and `pip` utilities.

The following sections will cover different aspect of how to use a-shell and know it's limitations.

## The Package Manager

Use the `pkg` command to install and manage packages:

```shell
# Show help information
pkg --help

# List available packages
pkg search | more

# List installed packages
pkg list

# Install package
pkg install package_name

# Remove package
pkg remove package_name
```

# Using bookmarks

You can use the bookmarks feature to access iCloud folders.

```shell
# List bookmarks
showmarks

# Bookmark current directory
bookmark

# Delete a bookmark
deletemark bookmark_name

# Navigate to a bookmark
jump bookmark_name

# Navigate using cd
cd ~bookmark_name
```

## Favorite aliases

```shell
jq  yq -p=json -o=json
vi  vim
sm  showmarks | awk '{sub(/^[^:]+:/, "\033[38;2;166;200;255m&\033[0m"); print}'
ll  ls -lrt
la  ls -la
smn showmarks | awk '{sub(/:.*/, ""); print "\033[38;2;166;200;255m" $0 "\033[0m"}'
```

## The $HOME directory

On a-shell the Home directory and working directory are not the same:

*Home directory:* $HOME  or ~ for short
*Working directory: ~/Documents

This means when you issue a `cd` command you will be taken to `~/Documents`

Additionally, be careful when using the `~` shorthand in scripts. Do not enclose the character in quotes:

```shell
# Wrong:
docs_folder="~/Documents"

# Fine:
docs_folder=~/Documents

# Fine:
docs_folder="$HOME/Documents"
```

## iCloud Access

You can store files in your iCloud folder by using the `~cloud` bookmark.

A good practice is to creater bookmarks inside this folder to access subfolders quickly.

You can also access other iCloud folders by using the `pickFolder` command. This command will open a window and let you choose what folder to gain access to.

When using `pickFolder` the selected folder will be available as a bookmark named with the folder name. To revoke access to the folder use the `deletemark` command.

## Custom configuration and scripts

Included in this repository there's a [files](files/) folder that contains configuration files and scripts used in my a-shell setup.

If you have a fresh a-Shell install you can set them up as follows:

- Look for a folder called a-Shell iCloud Drive and clone ashell-KB inside it.
- Run [install.sh](install.sh) from your a-shell command line:

```shell
# cd into repository using ~cloud bookmark
cd ~cloud/ashell-KB

# Force download if not synced
downloadFile install.sh

# Setup files in your a-Shell working directory
./install.sh

# Change into working directory
cd

# Install packages
./packages.sh
```
